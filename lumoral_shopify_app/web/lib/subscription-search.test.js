import test from 'node:test';
import assert from 'node:assert/strict';
import {
  createSearchRequester,
  fetchSubscriptionSearchPage,
  fetchSubscriptionOrderCounts,
} from './subscription-search.js';

const connection = (nodes, hasNextPage = false, endCursor = null) => ({
  nodes,
  pageInfo: { hasNextPage, endCursor },
});

test('search paginates all products without requesting order history', async () => {
  const calls = [];
  const request = async (query, variables) => {
    calls.push({ query, variables });
    if (calls.length === 1)
      return {
        data: {
          subscriptionContracts: connection(
            [
              {
                id: 'contract',
                lines: connection([{ title: 'First' }], true, 'line-1'),
              },
            ],
            true,
            'contract-1',
          ),
        },
      };
    return {
      data: {
        subscriptionContract: { lines: connection([{ title: 'Second' }]) },
      },
    };
  };
  const result = await fetchSubscriptionSearchPage(request, 'previous');
  assert.deepEqual(
    result.nodes[0].lines.nodes.map((line) => line.title),
    ['First', 'Second'],
  );
  assert.equal(result.pageInfo.endCursor, 'contract-1');
  assert.deepEqual(calls[0].variables, { after: 'previous' });
  assert.deepEqual(calls[1].variables, { id: 'contract', after: 'line-1' });
  assert.doesNotMatch(calls[0].query, /orders\(/);
});

test('missing pages and repeated cursors fail instead of claiming completeness', async () => {
  await assert.rejects(
    fetchSubscriptionSearchPage(async () => ({ data: {} })),
    /Incomplete/,
  );
  await assert.rejects(
    fetchSubscriptionSearchPage(
      async () => ({
        data: { subscriptionContracts: connection([], true, 'same') },
      }),
      'same',
    ),
    /Incomplete/,
  );
  let calls = 0;
  await assert.rejects(
    fetchSubscriptionSearchPage(async () => {
      calls += 1;
      return calls === 1
        ? {
            data: {
              subscriptionContracts: connection([
                { id: 'c', lines: connection([], true, 'same') },
              ]),
            },
          }
        : {
            data: {
              subscriptionContract: { lines: connection([], true, 'same') },
            },
          };
    }),
    /Incomplete/,
  );
});

test('order counts use bounded batches and count beyond 250 orders', async () => {
  const ids = Array.from({ length: 26 }, (_, i) => `c${i}`);
  const batches = [];
  const counts = await fetchSubscriptionOrderCounts(
    async (_query, variables) => {
      if (variables.ids) {
        batches.push(variables.ids.length);
        return {
          data: {
            nodes: variables.ids.map((id) => ({
              id,
              orders: connection(
                Array(20).fill({ id: 'o' }),
                id === 'c0',
                'first',
              ),
            })),
          },
        };
      }
      return {
        data: {
          subscriptionContract: {
            orders:
              variables.after === 'first'
                ? connection(Array(250).fill({ id: 'o' }), true, 'second')
                : connection([{ id: 'last' }]),
          },
        },
      };
    },
    ids,
  );
  assert.deepEqual(batches, [25, 1]);
  assert.equal(counts.c0, 271);
  assert.equal(counts.c25, 20);
});

test('Shopify throttles are retried with backoff and a finite retry limit', async () => {
  const throttled = Object.assign(new Error('Throttled'), {
    body: {
      errors: { graphQLErrors: [{ extensions: { code: 'THROTTLED' } }] },
    },
  });
  let attempts = 0;
  const waits = [];
  const request = createSearchRequester(
    {
      request: async () => {
        attempts += 1;
        if (attempts < 3) throw throttled;
        return { data: {} };
      },
    },
    async (ms) => waits.push(ms),
  );
  await request('query', {});
  assert.equal(attempts, 3);
  assert.ok(waits.some((ms) => ms >= 900));
  assert.ok(waits.some((ms) => ms >= 1900));

  attempts = 0;
  await assert.rejects(
    createSearchRequester(
      {
        request: async () => {
          attempts += 1;
          throw throttled;
        },
      },
      async () => {},
    )('query', {}),
    /Throttled/,
  );
  assert.equal(attempts, 4);
});

test('non-throttle errors are not retried or returned as successful data', async () => {
  let attempts = 0;
  const request = createSearchRequester(
    {
      request: async () => {
        attempts += 1;
        return { data: {}, errors: [{ message: 'Access denied' }] };
      },
    },
    async () => {},
  );
  await assert.rejects(request('query', {}), /Unable/);
  assert.equal(attempts, 1);
});

test('search requests leave enough throttle capacity for subsequent pages', async () => {
  const waits = [];
  const request = createSearchRequester(
    {
      request: async () => ({
        data: {},
        extensions: {
          cost: {
            requestedQueryCost: 400,
            throttleStatus: { currentlyAvailable: 300, restoreRate: 100 },
          },
        },
      }),
    },
    async (ms) => waits.push(ms),
  );
  await request('query', {});
  assert.ok(waits.some((ms) => ms >= 900 && ms <= 1000));
});
