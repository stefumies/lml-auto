import { FAILURE_STATUSES } from './subscription-failure-state.js';
import { updateContractStatus } from './subscription-contract.js';

const applyTerminalFailureState = async (
  client,
  subscriptionContractId,
  failureState,
) => {
  if (
    failureState?.status !== FAILURE_STATUSES.CANCELLED_AFTER_RETRIES ||
    !subscriptionContractId
  ) {
    return false;
  }

  await updateContractStatus(client, subscriptionContractId, 'CANCELLED');
  return true;
};

export { applyTerminalFailureState };
