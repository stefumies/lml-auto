const FAILURE_STATE_KEY_PREFIX = 'subscription_failure_state';
const WEBHOOK_EVENT_KEY_PREFIX = 'subscription_billing_webhook';
const BILLING_LOCK_KEY_PREFIX = 'subscription_billing_lock';
const RETRY_INDEX_KEY = 'subscription_failure_retries';
const WEBHOOK_EVENT_TTL_SECONDS = 60 * 60 * 24 * 7;
const BILLING_LOCK_TTL_SECONDS = 60 * 60 * 2;

const FAILURE_STATUSES = {
  PENDING: 'PENDING',
  FAILED: 'FAILED',
  CHALLENGED: 'CHALLENGED',
  CANCELLED_AFTER_RETRIES: 'CANCELLED_AFTER_RETRIES',
};

const normalizeContractId = (value) => {
  if (!value) return null;
  return `${value}`.startsWith('gid://shopify/SubscriptionContract/')
    ? `${value}`
    : `gid://shopify/SubscriptionContract/${value}`;
};

const summaryKey = (subscriptionContractId) =>
  `${FAILURE_STATE_KEY_PREFIX}:${normalizeContractId(subscriptionContractId)}`;

const eventKey = (billingAttemptId, status) =>
  `${WEBHOOK_EVENT_KEY_PREFIX}:${billingAttemptId}:${status}`;

const billingLockKey = (subscriptionContractId) =>
  `${BILLING_LOCK_KEY_PREFIX}:${normalizeContractId(subscriptionContractId)}`;

const getRetryIndexMember = (subscriptionContractId) =>
  normalizeContractId(subscriptionContractId);

const parseState = (value) => {
  if (!value) return null;
  try {
    return JSON.parse(value);
  } catch (_error) {
    return null;
  }
};

const getFailureState = async (redis, subscriptionContractId) => {
  const contractId = normalizeContractId(subscriptionContractId);
  if (!contractId) return null;

  const storedValue = await redis.get(summaryKey(contractId));
  return parseState(storedValue);
};

const getFailureStates = async (redis, subscriptionContractIds) => {
  if (!subscriptionContractIds.length) return {};

  const normalizedIds = subscriptionContractIds
    .map(normalizeContractId)
    .filter(Boolean);

  if (!normalizedIds.length) return {};

  const storedValues = await redis.mGet(
    normalizedIds.map((contractId) => summaryKey(contractId)),
  );

  return normalizedIds.reduce((accumulator, contractId, index) => {
    accumulator[contractId] = parseState(storedValues[index]);
    return accumulator;
  }, {});
};

const setRetryIndex = async (redis, subscriptionContractId, nextRetryAt) => {
  const retryMember = getRetryIndexMember(subscriptionContractId);
  if (!retryMember) return;

  if (!nextRetryAt) {
    await redis.zRem(RETRY_INDEX_KEY, retryMember);
    return;
  }

  await redis.zAdd(RETRY_INDEX_KEY, [
    {
      score: new Date(nextRetryAt).getTime(),
      value: retryMember,
    },
  ]);
};

const getDueRetryContractIds = async (redis, now = new Date()) => {
  const dueMembers = await redis.zRangeByScore(
    RETRY_INDEX_KEY,
    0,
    now.getTime(),
  );

  return dueMembers.map(normalizeContractId).filter(Boolean);
};

// Webhooks can arrive more than once or out of order, so state writes only
// replace the current record when the incoming attempt is not older.
const hasNewerState = (currentState, incomingState) => {
  if (!currentState?.lastAttemptAt || !incomingState?.lastAttemptAt) {
    return false;
  }

  const currentTimestamp = new Date(currentState.lastAttemptAt).getTime();
  const incomingTimestamp = new Date(incomingState.lastAttemptAt).getTime();

  if (Number.isNaN(currentTimestamp) || Number.isNaN(incomingTimestamp)) {
    return false;
  }

  if (currentTimestamp > incomingTimestamp) {
    return true;
  }

  if (currentTimestamp === incomingTimestamp) {
    return (
      currentState.billingAttemptId &&
      incomingState.billingAttemptId &&
      currentState.billingAttemptId !== incomingState.billingAttemptId
    );
  }

  return false;
};

const saveFailureState = async (redis, failureState) => {
  const normalizedState = {
    subscriptionContractId: normalizeContractId(
      failureState.subscriptionContractId,
    ),
    shop: failureState.shop ?? null,
    status: failureState.status,
    billingAttemptId: failureState.billingAttemptId ?? null,
    errorCode: failureState.errorCode ?? null,
    errorMessage: failureState.errorMessage ?? null,
    nextActionUrl: failureState.nextActionUrl ?? null,
    attemptCount: failureState.attemptCount ?? 1,
    lastAttemptAt: failureState.lastAttemptAt ?? new Date().toISOString(),
    nextRetryAt: failureState.nextRetryAt ?? null,
    cancelledAt: failureState.cancelledAt ?? null,
  };

  const currentState = await getFailureState(
    redis,
    normalizedState.subscriptionContractId,
  );

  if (currentState && hasNewerState(currentState, normalizedState)) {
    return currentState;
  }

  const attemptCount =
    typeof failureState.attemptCount === 'number'
      ? failureState.attemptCount
      : failureState.incrementAttemptCount === false
      ? currentState?.attemptCount ?? 0
      : currentState &&
        currentState.status !== FAILURE_STATUSES.CANCELLED_AFTER_RETRIES
      ? (currentState.attemptCount ?? 0) + 1
      : 1;

  const nextState = {
    ...normalizedState,
    attemptCount,
  };

  await redis.set(
    summaryKey(nextState.subscriptionContractId),
    JSON.stringify(nextState),
  );
  await setRetryIndex(
    redis,
    nextState.subscriptionContractId,
    nextState.nextRetryAt,
  );

  return nextState;
};

const clearFailureState = async (
  redis,
  subscriptionContractId,
  billingAttemptId = null,
  lastAttemptAt = null,
) => {
  const contractId = normalizeContractId(subscriptionContractId);
  if (!contractId) return false;

  const currentState = await getFailureState(redis, contractId);
  if (!currentState) {
    return true;
  }

  if (
    billingAttemptId &&
    currentState.billingAttemptId &&
    currentState.billingAttemptId !== billingAttemptId &&
    hasNewerState(currentState, {
      billingAttemptId,
      lastAttemptAt: lastAttemptAt ?? new Date(0).toISOString(),
    })
  ) {
    return false;
  }

  await redis.del(summaryKey(contractId));
  await setRetryIndex(redis, contractId, null);
  return true;
};

const acquireBillingLock = async (
  redis,
  subscriptionContractId,
  lockValue,
) => {
  const contractId = normalizeContractId(subscriptionContractId);
  if (!contractId) return false;

  // Pending attempts keep this lock until a webhook settles the outcome or the
  // TTL expires, which blocks duplicate attempts during the same billing cycle.
  const response = await redis.set(billingLockKey(contractId), lockValue, {
    NX: true,
    EX: BILLING_LOCK_TTL_SECONDS,
  });

  return response === 'OK';
};

const releaseBillingLock = async (
  redis,
  subscriptionContractId,
  lockValue = null,
) => {
  const contractId = normalizeContractId(subscriptionContractId);
  if (!contractId) return false;

  const lockKey = billingLockKey(contractId);

  if (!lockValue) {
    return (await redis.del(lockKey)) > 0;
  }

  const currentLockValue = await redis.get(lockKey);
  if (currentLockValue !== lockValue) {
    return false;
  }

  return (await redis.del(lockKey)) > 0;
};

const markWebhookEventProcessed = async (redis, billingAttemptId, status) => {
  if (!billingAttemptId) return true;

  // A short-lived idempotency key is enough here because Redis stores only the
  // current unresolved state, not a permanent billing history.
  const response = await redis.set(eventKey(billingAttemptId, status), '1', {
    NX: true,
    EX: WEBHOOK_EVENT_TTL_SECONDS,
  });

  return response === 'OK';
};

export {
  acquireBillingLock,
  FAILURE_STATUSES,
  clearFailureState,
  getDueRetryContractIds,
  getFailureState,
  getFailureStates,
  markWebhookEventProcessed,
  normalizeContractId,
  releaseBillingLock,
  saveFailureState,
};
