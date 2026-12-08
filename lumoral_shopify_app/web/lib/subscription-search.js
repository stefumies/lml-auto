// Keep the search feed separate from the order history used by the table.
const LINE_FIELDS = `
  id title variantTitle sku productId variantId sellingPlanName quantity
  currentPrice { amount currencyCode }
  variantImage { url altText }
`;

const SEARCH_QUERY = `
  query subscriptionSearch($after: String) {
    subscriptionContracts(first: 25, after: $after, sortKey: CREATED_AT, reverse: true) {
      nodes {
        id status createdAt updatedAt nextBillingDate lastPaymentStatus note
        billingPolicy { interval intervalCount }
        originOrder { id name }
        customer {
          id displayName email phone
          defaultAddress { address1 address2 city province zip country phone }
        }
        lines(first: 5) {
          nodes { ${LINE_FIELDS} }
          pageInfo { hasNextPage endCursor }
        }
      }
      pageInfo { hasNextPage endCursor }
    }
  }
`;

const LINES_QUERY = `
  query subscriptionSearchLines($id: ID!, $after: String!) {
    subscriptionContract(id: $id) {
      lines(first: 50, after: $after) {
        nodes { ${LINE_FIELDS} }
        pageInfo { hasNextPage endCursor }
      }
    }
  }
`;

const ORDER_COUNTS_QUERY = `
  query subscriptionSearchOrderCounts($ids: [ID!]!) {
    nodes(ids: $ids) {
      ... on SubscriptionContract {
        id
        orders(first: 20) {
          nodes { id }
          pageInfo { hasNextPage endCursor }
        }
      }
    }
  }
`;

const MORE_ORDERS_QUERY = `
  query subscriptionSearchMoreOrders($id: ID!, $after: String!) {
    subscriptionContract(id: $id) {
      orders(first: 250, after: $after) {
        nodes { id }
        pageInfo { hasNextPage endCursor }
      }
    }
  }
`;

const sleep = (ms) => new Promise((resolve) => setTimeout(resolve, ms));

// Pace subsequent requests using Shopify's cost information, and retry only
// throttling errors. Other errors must not look like an empty/complete search.
export const createSearchRequester = (client, wait = sleep) => {
  let nextRequestAt = 0;
  return async (query, variables) => {
    for (let attempt = 0; ; attempt += 1) {
      await wait(Math.max(0, nextRequestAt - Date.now()));
      try {
        const response = await client.request(query, { variables });
        const errors = response.errors?.graphQLErrors ?? response.errors;
        if (errors && (!Array.isArray(errors) || errors.length)) {
          const error = new Error('Unable to load subscription search data');
          error.body = { errors: { graphQLErrors: errors } };
          throw error;
        }
        const cost = response.extensions?.cost;
        const throttle = cost?.throttleStatus;
        if (throttle?.restoreRate > 0) {
          nextRequestAt =
            Date.now() +
            Math.max(
              0,
              (((cost.requestedQueryCost ?? 0) - throttle.currentlyAvailable) /
                throttle.restoreRate) *
                1000,
            );
          // Also leave capacity for the next HTTP page request from the browser.
          await wait(Math.max(0, nextRequestAt - Date.now()));
        }
        return response;
      } catch (error) {
        const errors =
          error.body?.errors?.graphQLErrors ??
          error.response?.errors?.graphQLErrors ??
          [];
        const throttled =
          error.response?.code === 429 ||
          error.response?.status === 429 ||
          (Array.isArray(errors) &&
            errors.some((item) => item.extensions?.code === 'THROTTLED'));
        if (!throttled || attempt >= 3) throw error;
        nextRequestAt = Date.now() + 1000 * 2 ** attempt;
      }
    }
  };
};

const requireConnection = (connection, previousCursor) => {
  if (
    !Array.isArray(connection?.nodes) ||
    typeof connection.pageInfo?.hasNextPage !== 'boolean' ||
    (connection.pageInfo.hasNextPage &&
      (!connection.pageInfo.endCursor ||
        connection.pageInfo.endCursor === previousCursor))
  ) {
    throw new Error('Incomplete subscription search response');
  }
  return connection;
};

export const fetchSubscriptionSearchPage = async (request, after = null) => {
  const response = await request(SEARCH_QUERY, { after });
  const connection = requireConnection(
    response.data?.subscriptionContracts,
    after,
  );
  for (const contract of connection.nodes) {
    let lines = requireConnection(contract.lines);
    const nodes = [...lines.nodes];
    while (lines.pageInfo.hasNextPage) {
      const cursor = lines.pageInfo.endCursor;
      const response = await request(LINES_QUERY, {
        id: contract.id,
        after: cursor,
      });
      lines = requireConnection(
        response.data?.subscriptionContract?.lines,
        cursor,
      );
      nodes.push(...lines.nodes);
    }
    contract.lines = { nodes };
  }
  return connection;
};

// Only hydrate counts for visible search results. No order history is sent to
// the browser, and every order page is counted (including contracts over 250).
export const fetchSubscriptionOrderCounts = async (request, ids) => {
  const counts = {};
  for (let offset = 0; offset < ids.length; offset += 25) {
    const response = await request(ORDER_COUNTS_QUERY, {
      ids: ids.slice(offset, offset + 25),
    });
    if (!Array.isArray(response.data?.nodes))
      throw new Error('Missing subscriptions');
    for (const contract of response.data.nodes) {
      if (!contract) continue;
      let orders = requireConnection(contract.orders);
      let count = orders.nodes.length;
      while (orders.pageInfo.hasNextPage) {
        const cursor = orders.pageInfo.endCursor;
        const response = await request(MORE_ORDERS_QUERY, {
          id: contract.id,
          after: cursor,
        });
        orders = requireConnection(
          response.data?.subscriptionContract?.orders,
          cursor,
        );
        count += orders.nodes.length;
      }
      counts[contract.id] = count;
    }
  }
  return counts;
};
