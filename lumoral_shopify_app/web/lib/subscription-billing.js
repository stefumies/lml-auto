import {
  CHANGE_BILLING,
  CREATE_BILLING_ATTEMPT,
  findNextBillingDate,
  rand,
} from '../routes/common.js';
import {
  acquireBillingLock,
  clearFailureState,
  FAILURE_STATUSES,
  getFailureState,
  releaseBillingLock,
  saveFailureState,
} from './subscription-failure-state.js';
import { applyTerminalFailureState } from './subscription-failure-actions.js';
import { getResolvedFailureState } from './subscription-retry-policy.js';
import { createHash } from 'crypto';

const BILLING_OUTCOME_STATUSES = {
  SUCCESS: 'SUCCESS',
  PENDING: 'PENDING',
  FAILED: FAILURE_STATUSES.FAILED,
  CHALLENGED: FAILURE_STATUSES.CHALLENGED,
};

const BILLING_ATTEMPT_STATE_TYPES = {
  ACTION_REQUIRED: 'SubscriptionBillingAttemptActionRequiredState',
  FAILED: 'SubscriptionBillingAttemptFailedState',
  PENDING: 'SubscriptionBillingAttemptPendingState',
  SUCCESS: 'SubscriptionBillingAttemptSuccessState',
};

const getAttemptTimestamp = (billingAttempt) =>
  billingAttempt?.completedAt ||
  billingAttempt?.createdAt ||
  billingAttempt?.originTime ||
  new Date().toISOString();

const buildBillingIdempotencyKey = (contractId, billingCycleKey) =>
  `billing-${createHash('sha256')
    .update(`${contractId}:${billingCycleKey}`)
    .digest('hex')}`;

const getBillingAttemptStateType = (billingAttempt) =>
  billingAttempt?.state?.__typename ?? null;

const getBillingAttemptNextActionUrl = (billingAttempt) =>
  billingAttempt?.state?.action?.nextActionUrl ?? null;

const getBillingOutcomeStatus = (billingAttempt) => {
  if (!billingAttempt) {
    return BILLING_OUTCOME_STATUSES.FAILED;
  }

  const stateType = getBillingAttemptStateType(billingAttempt);

  if (stateType === BILLING_ATTEMPT_STATE_TYPES.ACTION_REQUIRED) {
    return BILLING_OUTCOME_STATUSES.CHALLENGED;
  }

  if (stateType === BILLING_ATTEMPT_STATE_TYPES.SUCCESS) {
    return BILLING_OUTCOME_STATUSES.SUCCESS;
  }

  if (stateType === BILLING_ATTEMPT_STATE_TYPES.FAILED) {
    return BILLING_OUTCOME_STATUSES.FAILED;
  }

  if (stateType === BILLING_ATTEMPT_STATE_TYPES.PENDING) {
    return BILLING_OUTCOME_STATUSES.PENDING;
  }

  // Shopify can return a newly created attempt before the final billing result
  // is settled. Treat that as in-flight so webhooks can resolve it later.
  return BILLING_OUTCOME_STATUSES.PENDING;
};

const createBillingAttempt = async ({
  client,
  contractId,
  idempotencyKey = `${rand()}${rand()}`,
}) => {
  return client.request(CREATE_BILLING_ATTEMPT, {
    variables: {
      idempotencyKey,
      subscriptionId: contractId,
    },
  });
};

// Phase 1 treats the mutation response as authoritative enough to decide whether
// the billing cycle can advance, while webhooks keep Redis state in sync later.
const evaluateBillingAttemptResult = async ({
  response,
  client,
  contractId,
  redis,
  shop,
  idempotencyKey,
  lockValue,
}) => {
  const payload = response?.data?.subscriptionBillingAttemptCreate;
  const userErrors = payload?.userErrors ?? [];
  const billingAttempt = payload?.subscriptionBillingAttempt ?? null;
  const currentFailureState = await getFailureState(redis, contractId);

  if (userErrors.length > 0) {
    const resolvedFailureState = getResolvedFailureState({
      currentState: currentFailureState,
      contractId,
      shop,
      status: FAILURE_STATUSES.FAILED,
      billingAttemptId: billingAttempt?.id ?? idempotencyKey,
      errorCode: userErrors[0]?.code ?? 'USER_ERROR',
      errorMessage: userErrors.map((error) => error.message).join('; '),
      nextActionUrl: getBillingAttemptNextActionUrl(billingAttempt),
      lastAttemptAt: getAttemptTimestamp(billingAttempt),
    });
    const failureState = await saveFailureState(redis, resolvedFailureState);

    await applyTerminalFailureState(client, contractId, failureState);
    await releaseBillingLock(redis, contractId, lockValue);

    return {
      response,
      billingAttempt,
      outcomeStatus: BILLING_OUTCOME_STATUSES.FAILED,
      nextBillingDateUpdated: false,
      failureState,
      userErrors,
    };
  }

  const outcomeStatus = getBillingOutcomeStatus(billingAttempt);

  if (outcomeStatus === BILLING_OUTCOME_STATUSES.SUCCESS) {
    const newDate = findNextBillingDate(
      billingAttempt.originTime,
      billingAttempt.subscriptionContract.billingPolicy,
    );

    const updatedContract = await client.request(CHANGE_BILLING, {
      variables: {
        date: newDate,
        contractId,
      },
    });

    await clearFailureState(
      redis,
      billingAttempt?.subscriptionContract?.id ?? contractId,
      billingAttempt?.id ?? null,
      getAttemptTimestamp(billingAttempt),
    );
    await releaseBillingLock(redis, contractId, lockValue);

    return {
      response,
      billingAttempt,
      outcomeStatus,
      nextBillingDateUpdated: true,
      updatedContract,
      failureState: null,
      userErrors,
    };
  }

  if (outcomeStatus === BILLING_OUTCOME_STATUSES.PENDING) {
    // Persist unresolved attempts so the next sweep knows this billing cycle is
    // already in flight even before the webhook arrives.
    const failureState = await saveFailureState(redis, {
      subscriptionContractId: billingAttempt?.subscriptionContract?.id ?? contractId,
      shop,
      status: FAILURE_STATUSES.PENDING,
      billingAttemptId: billingAttempt?.id ?? idempotencyKey,
      errorCode: null,
      errorMessage: 'Billing attempt is still pending',
      nextActionUrl: getBillingAttemptNextActionUrl(billingAttempt),
      attemptCount: currentFailureState?.attemptCount ?? 0,
      lastAttemptAt: getAttemptTimestamp(billingAttempt),
      nextRetryAt: null,
    });

    return {
      response,
      billingAttempt,
      outcomeStatus,
      nextBillingDateUpdated: false,
      failureState,
      userErrors,
    };
  }

  const resolvedFailureState = getResolvedFailureState({
    currentState: currentFailureState,
    contractId: billingAttempt?.subscriptionContract?.id ?? contractId,
    shop,
    status: outcomeStatus,
    billingAttemptId: billingAttempt?.id ?? idempotencyKey,
    errorCode: null,
    errorMessage:
      outcomeStatus === BILLING_OUTCOME_STATUSES.CHALLENGED
        ? 'Billing attempt requires merchant action'
        : 'Billing attempt did not complete successfully',
    nextActionUrl: getBillingAttemptNextActionUrl(billingAttempt),
    lastAttemptAt: getAttemptTimestamp(billingAttempt),
  });
  const failureState = await saveFailureState(redis, resolvedFailureState);

  await applyTerminalFailureState(
    client,
    billingAttempt?.subscriptionContract?.id ?? contractId,
    failureState,
  );
  await releaseBillingLock(redis, contractId, lockValue);

  return {
    response,
    billingAttempt,
    outcomeStatus,
    nextBillingDateUpdated: false,
    failureState,
    userErrors,
  };
};

const createAndEvaluateBillingAttempt = async ({
  client,
  contractId,
  redis,
  shop,
  billingCycleKey = new Date().toISOString().slice(0, 10),
  idempotencyKey = buildBillingIdempotencyKey(contractId, billingCycleKey),
}) => {
  const lockValue = idempotencyKey;
  const lockAcquired = await acquireBillingLock(redis, contractId, lockValue);

  if (!lockAcquired) {
    return {
      response: null,
      billingAttempt: null,
      outcomeStatus: BILLING_OUTCOME_STATUSES.PENDING,
      nextBillingDateUpdated: false,
      failureState: await getFailureState(redis, contractId),
      userErrors: [
        { message: 'Billing attempt already in progress for this contract' },
      ],
    };
  }

  try {
    const response = await createBillingAttempt({
      client,
      contractId,
      idempotencyKey,
    });
    console.dir(response, { depth: null })

    return evaluateBillingAttemptResult({
      response,
      client,
      contractId,
      redis,
      shop,
      idempotencyKey,
      lockValue,
    });
  } catch (error) {
    await releaseBillingLock(redis, contractId, lockValue);
    throw error;
  }
};

export {
  BILLING_OUTCOME_STATUSES,
  buildBillingIdempotencyKey,
  createAndEvaluateBillingAttempt,
  createBillingAttempt,
  evaluateBillingAttemptResult,
};
