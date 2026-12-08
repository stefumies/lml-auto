import { DeliveryMethod } from '@shopify/shopify-api';
import shopify from './shopify.js';
import { CHANGE_BILLING, findNextBillingDate } from './routes/common.js';
import {
  FAILURE_STATUSES,
  clearFailureState,
  getFailureState,
  markWebhookEventProcessed,
  normalizeContractId,
  releaseBillingLock,
  saveFailureState,
} from './lib/subscription-failure-state.js';
import redis from './lib/redis.js';
import { applyTerminalFailureState } from './lib/subscription-failure-actions.js';
import { getResolvedFailureState } from './lib/subscription-retry-policy.js';

const callbackUrl = '/api/webhooks';
const GET_SUCCESS_CONTRACT_QUERY = `
  query successContract($id: ID!) {
    subscriptionContract(id: $id) {
      id
      billingPolicy {
        interval
        intervalCount
      }
    }
  }
`;

const loadOfflineSession = async (shop) => {
  return (
    (await shopify.config.sessionStorage.loadSession(`offline_${shop}`)) ??
    (await shopify.config.sessionStorage.loadSession(shop))
  );
};

const getNestedValue = (object, path) =>
  path.split('.').reduce((value, segment) => value?.[segment], object);

const firstDefined = (payload, paths) => {
  for (const path of paths) {
    const value = getNestedValue(payload, path);
    if (value !== undefined && value !== null && value !== '') {
      return value;
    }
  }

  return null;
};

// Shopify webhook payloads for subscription billing are not fully uniform across
// topics, so we normalize the few fields phase 1 needs from several candidates.
const extractBillingState = (payload, fallbackStatus) => {
  const subscriptionContractId = normalizeContractId(
    firstDefined(payload, [
      'subscription_contract_admin_graphql_api_id',
      'subscriptionContract.admin_graphql_api_id',
      'subscriptionContract.id',
      'subscription_billing_attempt.subscription_contract_id',
      'subscription_billing_attempt.subscription_contract_admin_graphql_api_id',
      'admin_graphql_api_subscription_contract_id',
      'subscription_contract.id',
      'subscription_contract_id',
      'subscriptionContractId',
    ]),
  );

  const billingAttemptId = firstDefined(payload, [
    'admin_graphql_api_id',
    'subscription_billing_attempt.admin_graphql_api_id',
    'subscriptionBillingAttempt.admin_graphql_api_id',
    'subscriptionBillingAttempt.id',
    'id',
  ]);

  return {
    subscriptionContractId,
    billingAttemptId,
    originTime: firstDefined(payload, ['origin_time', 'originTime']),
    lastAttemptAt:
      firstDefined(payload, [
        'completed_at',
        'completedAt',
        'created_at',
        'createdAt',
        'updated_at',
        'updatedAt',
        'origin_time',
        'originTime',
      ]) ?? new Date().toISOString(),
    errorCode: firstDefined(payload, ['error_code', 'errorCode']),
    errorMessage: firstDefined(payload, ['error_message', 'errorMessage']),
    nextActionUrl: firstDefined(payload, ['next_action_url', 'nextActionUrl']),
    status:
      fallbackStatus ??
      (firstDefined(payload, ['next_action_url', 'nextActionUrl'])
        ? FAILURE_STATUSES.CHALLENGED
        : FAILURE_STATUSES.FAILED),
  };
};

const handleBillingSuccess = async (shop, payload) => {
  console.info('Received subscription billing success webhook payload:', {
    shop,
    payload,
  });

  const state = extractBillingState(payload, FAILURE_STATUSES.FAILED);
  console.info('Parsed subscription billing success webhook:', {
    shop,
    subscriptionContractId: state.subscriptionContractId,
    billingAttemptId: state.billingAttemptId,
  });
  if (!state.subscriptionContractId) return;

  const processed = await markWebhookEventProcessed(
    redis,
    state.billingAttemptId,
    'SUCCESS',
  );
  console.info('Success webhook dedupe result:', { processed });

  if (!processed) return;

  const currentState = await getFailureState(redis, state.subscriptionContractId);

  // Only advance the billing cycle automatically when this success is resolving
  // a stored pending attempt. If the pending state was already cleared manually,
  // skipping here avoids moving the billing date twice for the same cycle.
  if (currentState?.status === FAILURE_STATUSES.PENDING) {
    const session = await loadOfflineSession(shop);

    if (!session) {
      console.error('No offline session found for shop:', shop);
      return;
    }

    const client = new shopify.api.clients.Graphql({ session });
    const contractResponse = await client.request(GET_SUCCESS_CONTRACT_QUERY, {
      variables: { id: state.subscriptionContractId },
    });
    const contract = contractResponse?.data?.subscriptionContract;

    if (!contract?.billingPolicy) {
      console.error(
        'Missing billing policy for successful billing webhook:',
        state.subscriptionContractId,
      );
      return;
    }

    const billingCycleBase =
      state.originTime ?? currentState.lastAttemptAt ?? state.lastAttemptAt;
    const nextBillingDate = findNextBillingDate(
      billingCycleBase,
      contract.billingPolicy,
    );

    await client.request(CHANGE_BILLING, {
      variables: {
        contractId: state.subscriptionContractId,
        date: nextBillingDate,
      },
    });
    console.info('Updated next billing date from success webhook:', {
      subscriptionContractId: state.subscriptionContractId,
      nextBillingDate,
    });
  } else {
    console.info('Skipping next billing date update for success webhook:', {
      subscriptionContractId: state.subscriptionContractId,
      reason:
        currentState?.status
          ? `current state is ${currentState.status}`
          : 'no Redis failure state found',
    });
  }

  const cleared = await clearFailureState(
    redis,
    state.subscriptionContractId,
    state.billingAttemptId,
    state.lastAttemptAt,
  );

  const lockReleased = await releaseBillingLock(
    redis,
    state.subscriptionContractId,
  );
  console.info('Finished success webhook handling:', {
    subscriptionContractId: state.subscriptionContractId,
    cleared,
    lockReleased,
  });
};

const handleBillingFailure = async (shop, payload, status) => {
  console.info('Received subscription billing failure webhook payload:', {
    shop,
    status,
    payload,
  });

  const state = extractBillingState(payload, status);
  console.info('Parsed subscription billing failure webhook:', {
    shop,
    status,
    subscriptionContractId: state.subscriptionContractId,
    billingAttemptId: state.billingAttemptId,
  });
  if (!state.subscriptionContractId) return;

  const processed = await markWebhookEventProcessed(
    redis,
    state.billingAttemptId,
    status,
  );
  console.info('Failure webhook dedupe result:', { status, processed });

  if (!processed) return;

  const currentState = await getFailureState(
    redis,
    state.subscriptionContractId,
  );
  const resolvedFailureState = getResolvedFailureState({
    currentState,
    contractId: state.subscriptionContractId,
    shop,
    status,
    billingAttemptId: state.billingAttemptId,
    errorCode: state.errorCode,
    errorMessage: state.errorMessage,
    nextActionUrl: state.nextActionUrl,
    lastAttemptAt: state.lastAttemptAt,
  });

  const failureState = await saveFailureState(redis, resolvedFailureState);

  const lockReleased = await releaseBillingLock(
    redis,
    state.subscriptionContractId,
  );
  console.info('Finished failure webhook handling:', {
    subscriptionContractId: state.subscriptionContractId,
    savedStatus: failureState?.status,
    nextRetryAt: failureState?.nextRetryAt,
    lockReleased,
  });

  if (failureState.status === FAILURE_STATUSES.CANCELLED_AFTER_RETRIES) {
    const session = await loadOfflineSession(shop);

    if (!session) {
      console.error('No offline session found for shop:', shop);
      return;
    }

    const client = new shopify.api.clients.Graphql({ session });
    await applyTerminalFailureState(
      client,
      state.subscriptionContractId,
      failureState,
    );
  }
};

/**
 * @type {{[key: string]: import("@shopify/shopify-api").WebhookHandler}}
 */
export default {
  CUSTOMERS_DATA_REQUEST: {
    deliveryMethod: DeliveryMethod.Http,
    callbackUrl,
    callback: async (_topic, _shop, _body, _webhookId) => {},
  },
  CUSTOMERS_REDACT: {
    deliveryMethod: DeliveryMethod.Http,
    callbackUrl,
    callback: async (_topic, _shop, _body, _webhookId) => {},
  },
  SHOP_REDACT: {
    deliveryMethod: DeliveryMethod.Http,
    callbackUrl,
    callback: async (_topic, _shop, _body, _webhookId) => {},
  },
  SUBSCRIPTION_BILLING_ATTEMPTS_SUCCESS: {
    deliveryMethod: DeliveryMethod.Http,
    callbackUrl,
    callback: async (_topic, shop, body, _webhookId) => {
      await handleBillingSuccess(shop, JSON.parse(body));
    },
  },
  SUBSCRIPTION_BILLING_ATTEMPTS_FAILURE: {
    deliveryMethod: DeliveryMethod.Http,
    callbackUrl,
    callback: async (_topic, shop, body, _webhookId) => {
      await handleBillingFailure(
        shop,
        JSON.parse(body),
        FAILURE_STATUSES.FAILED,
      );
    },
  },
  SUBSCRIPTION_BILLING_ATTEMPTS_CHALLENGED: {
    deliveryMethod: DeliveryMethod.Http,
    callbackUrl,
    callback: async (_topic, shop, body, _webhookId) => {
      await handleBillingFailure(
        shop,
        JSON.parse(body),
        FAILURE_STATUSES.CHALLENGED,
      );
    },
  },
  SUBSCRIPTION_CONTRACTS_FAIL: {
    deliveryMethod: DeliveryMethod.Http,
    callbackUrl,
    callback: async (_topic, shop, body, _webhookId) => {
      await handleBillingFailure(
        shop,
        JSON.parse(body),
        FAILURE_STATUSES.FAILED,
      );
    },
  },
};
