import shopify from '../shopify.js';
import redis from './redis.js';
import { createAndEvaluateBillingAttempt } from './subscription-billing.js';
import { fetchAllSubscriptions } from './subscription-list.js';
import {
  FAILURE_STATUSES,
  getDueRetryContractIds,
  getFailureState,
  getFailureStates,
} from './subscription-failure-state.js';

const normalizeShopDomain = (shop) => {
  if (!shop) return shop;
  return `${shop}`.startsWith('offline_') ? `${shop}`.slice(8) : `${shop}`;
};

const buildRetryBillingCycleKey = (nextBillingDate, failureState) =>
  `${nextBillingDate}:retry:${(failureState?.attemptCount ?? 0) + 1}`;

const createBilling = async (client, contractId, shop, billingCycleKey) => {
  return createAndEvaluateBillingAttempt({
    client,
    contractId,
    redis,
    shop,
    billingCycleKey,
  });
};

const processSubscriptions = async (store) => {
  const session = await shopify.config.sessionStorage.loadSession(store);

  if (!session) {
    throw new Error('No session found');
  }

  const client = new shopify.api.clients.Graphql({ session });
  const allSubscriptions = await fetchAllSubscriptions(client);
  const normalizedStore = normalizeShopDomain(store);

  const subscriptionsById = allSubscriptions.reduce(
    (accumulator, subscription) => {
      accumulator[subscription.id] = subscription;
      return accumulator;
    },
    {},
  );

  let normalRenewalsProcessed = 0;
  let retriesProcessed = 0;
  const today = new Date();
  today.setUTCHours(0, 0, 0, 0);

  for (const subscription of allSubscriptions) {
    const billingDate = new Date(subscription.nextBillingDate);
    billingDate.setUTCHours(0, 0, 0, 0);

    if (
      billingDate.getTime() === today.getTime() &&
      subscription.status === 'ACTIVE'
    ) {
      const failureState = await getFailureState(redis, subscription.id);

      if (failureState) {
        continue;
      }

      await createBilling(
        client,
        subscription.id,
        store,
        subscription.nextBillingDate,
      );
      normalRenewalsProcessed += 1;
    }
  }

  const dueRetryContractIds = await getDueRetryContractIds(redis);
  const failureStatesById = await getFailureStates(redis, dueRetryContractIds);

  for (const contractId of dueRetryContractIds) {
    const failureState = failureStatesById[contractId];
    const subscription = subscriptionsById[contractId];

    if (
      !failureState ||
      normalizeShopDomain(failureState.shop) !== normalizedStore
    ) {
      continue;
    }

    if (
      failureState.status !== FAILURE_STATUSES.FAILED ||
      !failureState.nextRetryAt ||
      new Date(failureState.nextRetryAt).getTime() > Date.now()
    ) {
      continue;
    }

    if (!subscription || subscription.status !== 'ACTIVE') {
      continue;
    }

    // Failed retries need a fresh idempotency key per retry window so Shopify
    // performs a new collection attempt instead of collapsing to the original
    // billing attempt for this billing cycle.
    await createBilling(
      client,
      contractId,
      store,
      buildRetryBillingCycleKey(subscription.nextBillingDate, failureState),
    );
    retriesProcessed += 1;
  }

  return {
    store,
    normalRenewalsProcessed,
    retriesProcessed,
    totalProcessed: normalRenewalsProcessed + retriesProcessed,
  };
};

export { processSubscriptions };
