const GET_SUBSCRIPTIONS_QUERY = `
  query subscriptions($first: Int, $after: String) {
    subscriptionContracts(first: $first, after: $after) {
      nodes {
        id
        nextBillingDate
        status
        customAttributes {
          key
          value
        }
      }
      pageInfo {
        endCursor
        startCursor
        hasNextPage
        hasPreviousPage
      }
    }
  }
`;

const fetchAllSubscriptions = async (client, first = 30) => {
  let allSubscriptions = [];
  let endCursor = null;
  let hasNextPage = true;

  while (hasNextPage) {
    const response = await client.request(GET_SUBSCRIPTIONS_QUERY, {
      variables: { first, after: endCursor },
    });

    const subscriptions = response.data.subscriptionContracts.nodes;
    allSubscriptions = allSubscriptions.concat(subscriptions);

    endCursor = response.data.subscriptionContracts.pageInfo.endCursor;
    hasNextPage = response.data.subscriptionContracts.pageInfo.hasNextPage;
  }

  return allSubscriptions;
};

export { fetchAllSubscriptions, GET_SUBSCRIPTIONS_QUERY };
