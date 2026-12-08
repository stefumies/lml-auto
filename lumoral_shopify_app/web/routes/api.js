import express from 'express';
import shopify from '../shopify.js';
import { CHANGE_BILLING, findNextBillingDate, store_id } from './common.js';
import redis from '../lib/redis.js';
import { updateContractStatus } from '../lib/subscription-contract.js';
import { createAndEvaluateBillingAttempt } from '../lib/subscription-billing.js';
import { applyTerminalFailureState } from '../lib/subscription-failure-actions.js';
import { getResolvedFailureState } from '../lib/subscription-retry-policy.js';
import {
  createSearchRequester,
  fetchSubscriptionSearchPage,
  fetchSubscriptionOrderCounts,
} from '../lib/subscription-search.js';
import {
  clearFailureState,
  FAILURE_STATUSES,
  getFailureState,
  getFailureStates,
  normalizeContractId,
  releaseBillingLock,
  saveFailureState,
} from '../lib/subscription-failure-state.js';

const router = express.Router();

function logShopifyError(error) {
  console.error('Shopify request failed:', error?.message ?? error);

  if (error?.body) {
    console.dir(error.body, { depth: null });
  }

  if (error?.response?.body) {
    console.dir(error.response.body, { depth: null });
  }

  if (error?.response?.errors) {
    console.dir(error.response.errors, { depth: null });
  }

  if (error?.stack) {
    console.error(error.stack);
  }
}

const withFailureState = (node, failureStatesById) => ({
  ...node,
  failureState: failureStatesById[normalizeContractId(node.id)] ?? null,
});

const GET_PRODUCTS_QUERY = `
{
  products(first: 10) {
    edges {
      node {
        id
        title
        handle
        description
        featuredImage {
          url
        } 
        variants(first: 10) {
          nodes {
            id
            price
          }
        }
      }
    }
  }
}`;

router.get('/products', async (req, res) => {
  try {
    const session = await shopify.config.sessionStorage.loadSession(store_id);

    if (!session) {
      return res.status(401).send('No session found');
    }

    const client = new shopify.api.clients.Graphql({ session });

    const response = await client.request(GET_PRODUCTS_QUERY);

    res.status(200).json(response);
  } catch (error) {
    console.error(error);
    res.status(500).send('Error fetching products');
  }
});


/*
  this route will update the status of a subscription
*/
router.get('/subscription/change_status/:id/:status', async (req, res) => {
  try {
    const session = res.locals.shopify.session;
    const client = new shopify.api.clients.Graphql({ session });
    const contractId = `gid://shopify/SubscriptionContract/${req.params.id}`;
    const status = req.params.status;
    const response = await updateContractStatus(client, contractId, status);

    if (status === 'ACTIVE') {
      await clearFailureState(redis, contractId);
    }

    res.status(200).json(response);
  } catch (error) {
    console.error(error);
    res.status(500).send('Error fetching subscriptions');
  }
});

const FORWARD_PAGINATION_QUERY = `
  query subscriptions(
    $first: Int,
    $after: String,
    $query: String,
    $reverse: Boolean,
    $sortKey: SubscriptionContractsSortKeys
  ) {
    subscriptionContracts(
      first: $first,
      after: $after,
      query: $query,
      reverse: $reverse,
      sortKey: $sortKey
    ) {
      nodes {
        id
        status
        orders(first: 250) {
          nodes {
            id
          }
          pageInfo {
            hasNextPage
          }
        }
        lastPaymentStatus
        lines(first: 1) {
          nodes {
            variantImage {
              url
              altText
            }
            variantId
            title
          }
        }
        lastPaymentStatus
        nextBillingDate
        customer {
          displayName
          id
          email
        }
        createdAt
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

const BACKWARD_PAGINATION_QUERY = `
  query subscriptions(
    $last: Int,
    $before: String,
    $query: String,
    $reverse: Boolean,
    $sortKey: SubscriptionContractsSortKeys
  ) {
    subscriptionContracts(
      last: $last,
      before: $before,
      query: $query,
      reverse: $reverse,
      sortKey: $sortKey
    ) {
      nodes {
        id
        status
        orders(first: 250) {
          nodes {
            id
          }
          pageInfo {
            hasNextPage
          }
        }
        lastPaymentStatus
        lines(first: 1) {
          nodes {
            variantImage {
              url
              altText
            }
            variantId
            title
          }
        }
        lastPaymentStatus
        nextBillingDate
        customer {
          displayName
          id
          email
        }
        createdAt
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

const SORT_KEYS = {
  CREATED_AT: 'created_at',
  STATUS: 'status',
};

const SORT_ORDERS = {
  ASC: 'asc',
  DESC: 'desc',
};

// Cloud Run dev still uses a production Node build, so use an explicit app
// environment first and only fall back to NODE_ENV for local development.
const isDevelopmentEnvironment = () =>
  process.env.APP_ENV === 'development' ||
  (!process.env.APP_ENV && process.env.NODE_ENV !== 'production');

const buildSubscriptionFilterQuery = (filter) => {
  const trimmedFilter = `${filter ?? ''}`.trim();
  if (!trimmedFilter) return null;

  return `id:${trimmedFilter}`;
};

const GET_RESOLVE_PENDING_CONTRACT_QUERY = `
  query resolvePendingContract($id: ID!) {
    subscriptionContract(id: $id) {
      id
      nextBillingDate
      billingPolicy {
        interval
        intervalCount
      }
    }
  }
`;

const normalizeBillingDateForMutation = (date) => {
  const selectedDate = new Date(`${date}T12:00:00.000Z`);
  if (Number.isNaN(selectedDate.getTime())) {
    return null;
  }

  const now = new Date();
  const today = now.toISOString().slice(0, 10);

  // Selecting "today" should still be valid later in the day, so use a
  // near-future timestamp instead of midnight UTC, which would already be past.
  if (date === today) {
    return new Date(now.getTime() + 5 * 60 * 1000).toISOString();
  }

  return selectedDate.toISOString();
};

router.get('/subscriptions', async (req, res) => {
  try {
    const session = res.locals.shopify.session;
    const client = new shopify.api.clients.Graphql({ session });

    const {
      first,
      after,
      last,
      before,
      filter,
      sortKey = SORT_KEYS.CREATED_AT,
      sortOrder = SORT_ORDERS.DESC,
    } = req.query;

    const normalizedSortKey = Object.values(SORT_KEYS).includes(sortKey)
      ? sortKey
      : SORT_KEYS.CREATED_AT;
    const normalizedSortOrder = Object.values(SORT_ORDERS).includes(sortOrder)
      ? sortOrder
      : SORT_ORDERS.DESC;
    const nativeSortKey =
      normalizedSortKey === SORT_KEYS.STATUS ? 'STATUS' : 'CREATED_AT';
    const nativeReverse = normalizedSortOrder === SORT_ORDERS.DESC;

    let query;
    let variables;

    if (last && before) {
      query = BACKWARD_PAGINATION_QUERY;
      variables = {
        last: parseInt(last, 10),
        before,
        query: buildSubscriptionFilterQuery(filter),
        reverse: nativeReverse,
        sortKey: nativeSortKey,
      };
    } else {
      query = FORWARD_PAGINATION_QUERY;
      variables = {
        first: parseInt(first, 10) || 50,
        after: after || null,
        query: buildSubscriptionFilterQuery(filter),
        reverse: nativeReverse,
        sortKey: nativeSortKey,
      };
    }

    const response = await client.request(query, {
      variables,
    });

    const contracts = response?.data?.subscriptionContracts?.nodes ?? [];
    const failureStatesById = await getFailureStates(
      redis,
      contracts.map((contract) => contract.id),
    );

    response.data.subscriptionContracts.nodes = contracts.map((contract) =>
      withFailureState(contract, failureStatesById),
    );

    res.status(200).json(response);
  } catch (error) {
    logShopifyError(error);
    res.status(500).send('Error fetching subscriptions');
  }
});

// These literal routes must precede /subscriptions/:customer_id.
router.get('/subscriptions/search', async (req, res) => {
  if (req.query.after !== undefined && typeof req.query.after !== 'string') {
    return res.status(400).json({ error: 'Invalid search cursor' });
  }
  res.set('Cache-Control', 'no-store');
  try {
    const client = new shopify.api.clients.Graphql({
      session: res.locals.shopify.session,
    });
    const connection = await fetchSubscriptionSearchPage(
      createSearchRequester(client),
      req.query.after || null,
    );
    const states = await getFailureStates(
      redis,
      connection.nodes.map((node) => node.id),
    );
    res.json({
      ...connection,
      nodes: connection.nodes.map((node) => withFailureState(node, states)),
    });
  } catch (error) {
    logShopifyError(error);
    res.status(500).json({ error: 'Unable to load subscription search data' });
  }
});

router.get('/subscriptions/search/order-counts', async (req, res) => {
  const ids = typeof req.query.ids === 'string' ? req.query.ids.split(',') : [];
  if (
    !ids.length ||
    ids.length > 50 ||
    ids.some((id) => !/^gid:\/\/shopify\/SubscriptionContract\/\d+$/.test(id))
  ) {
    return res
      .status(400)
      .json({ error: 'Expected up to 50 subscription IDs' });
  }
  res.set('Cache-Control', 'no-store');
  try {
    const client = new shopify.api.clients.Graphql({
      session: res.locals.shopify.session,
    });
    res.json(
      await fetchSubscriptionOrderCounts(createSearchRequester(client), ids),
    );
  } catch (error) {
    logShopifyError(error);
    res.status(500).json({ error: 'Unable to load order counts' });
  }
});

router.get('/subscriptions/:customer_id', async (req, res) => {
  const GET_CUSTOMER_SUBSCRIPTION_QUERY = `
  {
    customer(id: "gid://shopify/Customer/${req.params.customer_id}") {
      id
      displayName
      subscriptionContracts(first: 20) {
        nodes {
          id
          status
          orders(first: 250) {
            nodes {
              id
            }
            pageInfo {
              hasNextPage
            }
          }
          lastPaymentStatus
          lines(first: 1) {
            nodes {
              variantImage {
                url
                altText
              }
              variantId
              title
            }
          }
          lastPaymentStatus
          nextBillingDate
          customer {
            displayName
            id
          }
          createdAt
        }
      }
    }
  }  
  `;

  try {
    const session = res.locals.shopify.session;
    const client = new shopify.api.clients.Graphql({ session });

    const response = await client.request(GET_CUSTOMER_SUBSCRIPTION_QUERY);
    const contracts =
      response?.data?.customer?.subscriptionContracts?.nodes ?? [];
    const failureStatesById = await getFailureStates(
      redis,
      contracts.map((contract) => contract.id),
    );

    response.data.customer.subscriptionContracts.nodes = contracts.map(
      (contract) => withFailureState(contract, failureStatesById),
    );

    res.status(200).json(response);
  } catch (error) {
    logShopifyError(error);
    res.status(500).send('Error fetching products');
  }
});

/*
  this route will provide subscription detail
*/
router.get('/subscription/:id', async (req, res) => {
  const GET_SUBSCRIPTION_QUERY = `
  {
    subscriptionContract(id: "gid://shopify/SubscriptionContract/${req.params.id}") {
      createdAt
      customer {
        displayName
        email
        id
        addresses(first: 1) {
          address1
          address2
          countryCodeV2
          country
          city
          zip
        }
      }
      id
      customAttributes {
        key
        value
      }
      lastPaymentStatus
      lines(first: 10) {
        nodes {
          id
          quantity
          title
          variantId
          variantImage {
            url
            altText
          }
          variantTitle
          sellingPlanName
          sellingPlanId
          currentPrice {
            amount
            currencyCode
          }
        }
      }
      status
      updatedAt
      orders(first: 250, reverse: true) {
        nodes {
          id
          billingAddress {
            address1
            address2
            city
            country
            countryCodeV2
            id
          }
          createdAt
          fulfillable
        }
        pageInfo {
          hasNextPage
        }
      }
      nextBillingDate
    }
  }  
  `;

  try {
    const session = res.locals.shopify.session;
    const client = new shopify.api.clients.Graphql({ session });

    const response = await client.request(GET_SUBSCRIPTION_QUERY);
    response.data.subscriptionContract.failureState = await getFailureState(
      redis,
      response?.data?.subscriptionContract?.id,
    );
    response.meta = {
      isDevelopmentEnvironment: isDevelopmentEnvironment(),
    };

    res.status(200).json(response);
  } catch (error) {
    logShopifyError(error);
    res.status(500).send('Error fetching products');
  }
});

/*
  this route is used to manually create new orders for contracts
*/
router.get('/subscription/create_order/:id', async (req, res) => {
  try {
    const session = res.locals.shopify.session;
    const client = new shopify.api.clients.Graphql({ session });

    const contract = `gid://shopify/SubscriptionContract/${req.params.id}`;
    const result = await createAndEvaluateBillingAttempt({
      client,
      contractId: contract,
      redis,
      shop: session.shop,
    });

    return res.status(200).json(result);
  } catch (error) {
    console.error(error);
    res.status(500).send('Error fetching products');
  }
});

router.get('/subscription/change_billing_date/:id', async (req, res) => {
  try {
    if (!isDevelopmentEnvironment()) {
      return res.status(403).send('Changing billing date is only available in development');
    }

    const session = res.locals.shopify.session;
    const client = new shopify.api.clients.Graphql({ session });
    const contractId = `gid://shopify/SubscriptionContract/${req.params.id}`;
    const { date } = req.query;

    if (!date) {
      return res.status(400).send('Missing date');
    }

    const normalizedDate = normalizeBillingDateForMutation(`${date}`);
    if (!normalizedDate) {
      return res.status(400).send('Invalid date');
    }

    const response = await client.request(CHANGE_BILLING, {
      variables: {
        contractId,
        date: normalizedDate,
      },
    });

    res.status(200).json(response);
  } catch (error) {
    logShopifyError(error);
    res.status(500).send('Error changing billing date');
  }
});

router.get('/subscription/resolve_pending/:id', async (req, res) => {
  try {
    const session = res.locals.shopify.session;
    const client = new shopify.api.clients.Graphql({ session });
    const contractId = `gid://shopify/SubscriptionContract/${req.params.id}`;
    const failureState = await getFailureState(redis, contractId);

    if (!failureState) {
      return res.status(200).json({ resolved: true, alreadyResolved: true });
    }

    if (failureState.status !== 'PENDING') {
      return res.status(400).json({
        resolved: false,
        message: 'Only pending billing state can be resolved manually',
      });
    }

    const contractResponse = await client.request(
      GET_RESOLVE_PENDING_CONTRACT_QUERY,
      {
        variables: { id: contractId },
      },
    );
    const contract = contractResponse?.data?.subscriptionContract;

    if (!contract?.nextBillingDate || !contract?.billingPolicy) {
      return res.status(400).json({
        resolved: false,
        message: 'Unable to resolve pending billing without contract billing policy',
      });
    }

    const nextBillingDate = findNextBillingDate(
      contract.nextBillingDate,
      contract.billingPolicy,
    );

    await client.request(CHANGE_BILLING, {
      variables: {
        contractId,
        date: nextBillingDate,
      },
    });

    // This manual recovery action is only for clearing a stale pending billing
    // marker once the merchant has verified the billing result elsewhere.
    await clearFailureState(
      redis,
      contractId,
      failureState.billingAttemptId,
      failureState.lastAttemptAt,
    );
    await releaseBillingLock(redis, contractId);

    return res.status(200).json({
      resolved: true,
      nextBillingDate,
    });
  } catch (error) {
    console.error(error);
    res.status(500).send('Error resolving pending billing state');
  }
});

router.get('/subscription/resolve_pending_to_failure/:id', async (req, res) => {
  try {
    const session = res.locals.shopify.session;
    const client = new shopify.api.clients.Graphql({ session });
    const contractId = `gid://shopify/SubscriptionContract/${req.params.id}`;
    const failureState = await getFailureState(redis, contractId);

    if (!failureState) {
      return res.status(200).json({ resolved: true, alreadyResolved: true });
    }

    if (failureState.status !== FAILURE_STATUSES.PENDING) {
      return res.status(400).json({
        resolved: false,
        message: 'Only pending billing state can be resolved manually',
      });
    }

    // Reuse the standard retry policy so manual recovery behaves the same as a
    // late Shopify failure webhook for this in-flight billing attempt.
    const resolvedFailureState = getResolvedFailureState({
      currentState: failureState,
      contractId,
      shop: session.shop,
      status: FAILURE_STATUSES.FAILED,
      billingAttemptId: failureState.billingAttemptId,
      errorCode: failureState.errorCode ?? 'MANUAL_PENDING_FAILURE',
      errorMessage:
        failureState.errorMessage ??
        'Pending billing attempt was resolved manually as failed',
      nextActionUrl: null,
      lastAttemptAt: new Date().toISOString(),
    });

    const savedFailureState = await saveFailureState(redis, resolvedFailureState);
    await releaseBillingLock(redis, contractId);
    await applyTerminalFailureState(client, contractId, savedFailureState);

    return res.status(200).json({
      resolved: true,
      failureState: savedFailureState,
    });
  } catch (error) {
    console.error(error);
    res.status(500).send('Error resolving pending billing state to failure');
  }
});

async function fetchTotalOrdersCount(client, contractId) {
  let count = 0;
  let hasNextPage = true;
  let cursor = null;

  const ORDERS_COUNT_QUERY = `
    query getContractOrdersCount($id: ID!, $after: String) {
      subscriptionContract(id: $id) {
        orders(first: 250, after: $after) {
          nodes {
            id
          }
          pageInfo {
            hasNextPage
            endCursor
          }
        }
      }
    }
  `;

  while (hasNextPage) {
    const res = await client.request(ORDERS_COUNT_QUERY, {
      variables: { id: contractId, after: cursor },
    });

    const ordersData = res?.data?.subscriptionContract?.orders;
    const nodes = ordersData?.nodes ?? [];
    count += nodes.length;

    hasNextPage = ordersData?.pageInfo?.hasNextPage ?? false;
    cursor = ordersData?.pageInfo?.endCursor ?? null;
  }

  return count;
}

router.get('/subscriptions/export/csv', async (req, res) => {
  try {
    const session = res.locals.shopify.session;
    const client = new shopify.api.clients.Graphql({ session });

    res.setHeader('Content-Type', 'text/csv; charset=utf-8');
    res.setHeader(
      'Content-Disposition',
      `attachment; filename="subscription_contracts_${Date.now()}.csv"`
    );

    const csvHeaders = [
      'Subscription ID',
      'Product Title',
      'Selling Plan',
      'Order count',
      'Created At',
      'Customer ID',
      'Customer Name',
      'Customer Email',
      'Status',
      'Last Payment Status',
      'Failure Reason',
      'Retries',
      'Next Retry Date',
      'Next Billing Date',
    ].join(','); res.write(`${csvHeaders}\n`);

    let hasNextPage = true;
    let cursor = null;

    const EXPORT_QUERY = `
      query exportSubscriptionContracts($first: Int!, $after: String) {
        subscriptionContracts(first: $first, after: $after) {
          nodes {
            id
            status
            orders(first: 250) {
              nodes {
                id
              }
              pageInfo {
                hasNextPage
              }
            }
            lastPaymentStatus
            nextBillingDate
            createdAt
            customer {
              id
              displayName
              email
            }
            lines(first: 25) {
              nodes {
                title
                quantity
                variantTitle
                sellingPlanName
                currentPrice {
                  amount
                  currencyCode
                }
              }
            }
          }
          pageInfo {
            hasNextPage
            endCursor
          }
        }
      }
    `;

    while (hasNextPage) {
      const response = await client.request(EXPORT_QUERY, {
        variables: {
          first: 250, // Fetch maximum allowed nodes per page
          after: cursor,
        },
      });

      const data = response?.data?.subscriptionContracts;
      const contracts = data?.nodes ?? [];

      const failureStatesById = await getFailureStates(
        redis,
        contracts.map((c) => c.id)
      );

      for (const contract of contracts) {
        const sellingPlan = contract.lines?.nodes
          ?.map((line) => {
            return `${line.sellingPlanName}`;
          })
          .join(' | ') || '';

        const productTitles =
          contract.lines?.nodes?.map((line) => line.title).join(' | ') || '';

        const failureState =
          failureStatesById[normalizeContractId(contract.id)] ?? null;

        let orderCount = contract.orders?.nodes?.length ?? 0;
        const hasMoreOrders = contract.orders?.pageInfo?.hasNextPage;

        if (hasMoreOrders) {
          orderCount = await fetchTotalOrdersCount(client, contract.id);
        }

        const row = [
          normalizeContractId(contract.id),
          productTitles,
          sellingPlan,
          orderCount,
          contract.createdAt ? new Date(contract.createdAt).toISOString() : '',
          contract.customer?.id ? contract.customer.id.split('/').pop() : '',
          contract.customer?.displayName || '',
          contract.customer?.email || '',
          contract.status || '',
          contract.lastPaymentStatus || '',
          failureState?.errorMessage || '',
          failureState?.attemptCount ?? '',
          failureState?.nextRetryAt
            ? new Date(failureState.nextRetryAt).toISOString()
            : '',
          contract.nextBillingDate
            ? new Date(contract.nextBillingDate).toISOString()
            : '',
        ].map((value) => `"${String(value).replace(/"/g, '""')}"`);

        res.write(`${row.join(',')}\n`);
      }

      hasNextPage = data?.pageInfo?.hasNextPage ?? false;
      cursor = data?.pageInfo?.endCursor ?? null;
    }

    res.end();
  } catch (error) {
    logShopifyError(error);
    if (!res.headersSent) {
      res.status(500).send('Error exporting subscription contracts to CSV');
    } else {
      res.end();
    }
  }
});

export default router;
