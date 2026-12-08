import { FAILURE_STATUSES } from './subscription-failure-state.js';

const RETRY_DELAYS_IN_DAYS = [1, 2, 3, 4];

const addDays = (date, days) => {
  const nextDate = new Date(date);
  nextDate.setUTCDate(nextDate.getUTCDate() + days);
  return nextDate.toISOString();
};

const getRetrySchedule = (attemptCount, lastAttemptAt) => {
  const retryDelay = RETRY_DELAYS_IN_DAYS[attemptCount - 1];
  if (!retryDelay) {
    return null;
  }

  return addDays(lastAttemptAt, retryDelay);
};

const getResolvedFailureState = ({
  currentState,
  contractId,
  shop,
  billingAttemptId,
  lastAttemptAt,
  errorCode,
  errorMessage,
  nextActionUrl,
  status,
}) => {
  // A pending attempt can later resolve to failed or challenged with the same
  // billing attempt id, so only reuse the current record when it is already a
  // settled state.
  if (
    currentState?.billingAttemptId === billingAttemptId &&
    currentState?.status !== FAILURE_STATUSES.PENDING
  ) {
    return {
      ...currentState,
      subscriptionContractId: contractId,
      shop,
      status,
      errorCode,
      errorMessage,
      nextActionUrl,
      lastAttemptAt,
    };
  }

  if (status === FAILURE_STATUSES.CHALLENGED) {
    return {
      subscriptionContractId: contractId,
      shop,
      status,
      billingAttemptId,
      errorCode,
      errorMessage,
      nextActionUrl,
      attemptCount: currentState?.attemptCount ?? 0,
      lastAttemptAt,
      nextRetryAt: null,
      incrementAttemptCount: false,
    };
  }

  const attemptCount = (currentState?.attemptCount ?? 0) + 1;
  const nextRetryAt = getRetrySchedule(attemptCount, lastAttemptAt);

  if (nextRetryAt) {
    return {
      subscriptionContractId: contractId,
      shop,
      status,
      billingAttemptId,
      errorCode,
      errorMessage,
      nextActionUrl,
      attemptCount,
      lastAttemptAt,
      nextRetryAt,
    };
  }

  return {
    subscriptionContractId: contractId,
    shop,
    status: FAILURE_STATUSES.CANCELLED_AFTER_RETRIES,
    billingAttemptId,
    errorCode,
    errorMessage,
    nextActionUrl,
    attemptCount,
    lastAttemptAt,
    nextRetryAt: null,
    cancelledAt: lastAttemptAt,
    incrementAttemptCount: false,
  };
};

export { getResolvedFailureState };
