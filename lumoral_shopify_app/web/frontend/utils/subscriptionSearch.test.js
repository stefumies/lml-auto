import test from 'node:test';
import assert from 'node:assert/strict';
import {
  filterSubscriptions,
  indexSubscriptionPages,
} from './subscriptionSearch.js';

const contract = {
  id: 'gid://shopify/SubscriptionContract/1234',
  status: 'PAUSED',
  createdAt: '2026-11-03T12:00:00Z',
  nextBillingDate: '2026-12-04T12:00:00Z',
  originOrder: { id: 'gid://shopify/Order/5678', name: '#1001' },
  customer: {
    displayName: 'Väinö Virtanen',
    email: 'vaino@example.com',
    phone: '+358401234567',
    defaultAddress: { city: 'Helsinki', zip: '00100' },
  },
  lines: {
    nodes: [
      {
        title: 'Lumoral',
        sku: 'LUM-REFILL',
        sellingPlanName: 'Monthly',
        variantImage: { url: 'https://images.example/secret-image' },
      },
    ],
  },
  failureState: {
    status: 'CHALLENGED',
    errorMessage: 'Authentication needed',
    nextActionUrl: 'https://private.example/secret-action',
  },
};
const index = indexSubscriptionPages([{ nodes: [contract] }]);
const find = (text) => filterSubscriptions(index, text, 'created_at:desc');

test('partial, case/accent-insensitive multi-word matching spans fields', () => {
  assert.equal(find('VAINO helsin REFILL').length, 1);
  assert.equal(find('1234 example.com PAUSED').length, 1);
  assert.equal(find('#1234').length, 1);
  assert.equal(find('5678 #1001').length, 1);
  assert.equal(find('requires action authentication').length, 1);
  assert.equal(find('2026-12-04').length, 1);
  assert.equal(find('4.12.2026').length, 1);
  assert.equal(find('monthly 00100 +35840').length, 1);
  assert.equal(find('vaino missing').length, 0);
  assert.equal(find('   ').length, 1);
});

test('image and private action URLs are excluded from matching', () => {
  assert.equal(find('secret-image').length, 0);
  assert.equal(find('secret-action').length, 0);
});

test('deleted customers, absent dates/products and empty pages are safe', () => {
  const sparse = indexSubscriptionPages([
    {
      nodes: [
        {
          id: 'c',
          status: 'ACTIVE',
          createdAt: '2026-01-01',
          customer: null,
          lines: { nodes: [] },
          nextBillingDate: null,
        },
      ],
    },
  ]);
  assert.equal(
    filterSubscriptions(sparse, 'active resolved', 'status:asc').length,
    1,
  );
  assert.deepEqual(indexSubscriptionPages(), []);
});

test('all pages are indexed, duplicate IDs replaced, and sorting stays local', () => {
  const older = {
    ...contract,
    id: 'older',
    createdAt: '2025-01-01',
    status: 'ACTIVE',
  };
  const pages = indexSubscriptionPages([
    { nodes: [contract] },
    { nodes: [older, { ...contract, status: 'CANCELLED' }] },
  ]);
  assert.equal(pages.length, 2);
  assert.equal(filterSubscriptions(pages, '', 'created_at:asc')[0].id, 'older');
  assert.equal(
    filterSubscriptions(pages, '', 'created_at:desc')[0].status,
    'CANCELLED',
  );
  assert.equal(filterSubscriptions(pages, '', 'status:asc')[0].id, 'older');
  assert.equal(
    filterSubscriptions(pages, '', 'status:desc')[0].id,
    contract.id,
  );
});
