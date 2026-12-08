const store_id = 'offline_lumoral-sub-test.myshopify.com';

const rand = () => Math.random().toString(36).substring(2, 10);

const findNextBillingDate = (originTime, billingPolicy) => {
  const { interval, intervalCount } = billingPolicy;
  const date = new Date(originTime);

  switch (interval) {
    case 'DAY':
      date.setDate(date.getDate() + intervalCount);
      break;
    case 'WEEK':
      date.setDate(date.getDate() + 7 * intervalCount);
      break;
    case 'MONTH':
      date.setMonth(date.getMonth() + intervalCount);
      break;
    case 'YEAR':
      date.setFullYear(date.getFullYear() + intervalCount);
      break;
    default:
      throw new Error(`Unsupported interval type: ${interval}`);
  }

  return date.toISOString();
};

const CREATE_BILLING_ATTEMPT = `
  mutation attemptBilling(
    $idempotencyKey: String!,
    $subscriptionId: ID!
  ) {
    subscriptionBillingAttemptCreate(
      subscriptionBillingAttemptInput: {idempotencyKey: $idempotencyKey}
      subscriptionContractId: $subscriptionId
    ) {
      subscriptionBillingAttempt {
        completedAt
        createdAt
        id
        originTime
        state {
          __typename
          ... on SubscriptionBillingAttemptActionRequiredState {
            action {
              __typename
              ... on SubscriptionBillingAttemptPaymentChallenge {
                nextActionUrl
                status
              }
            }
          }
        }
        subscriptionContract {
          id
          nextBillingDate
          status
          updatedAt
          billingPolicy {
            interval
            intervalCount
          }
          createdAt
        }
      }
      userErrors {
        field
        code
        message
      }
    }
  }
`;

const CHANGE_BILLING = `
mutation changeBillingDate(
  $contractId: ID!,
  $date: DateTime!
) {
  subscriptionContractSetNextBillingDate(
    contractId: $contractId
    date: $date
  ) {
    contract {
      id
      nextBillingDate
    }
  }
}
`;

export {
  store_id,
  rand,
  findNextBillingDate,
  CHANGE_BILLING,
  CREATE_BILLING_ATTEMPT,
};
