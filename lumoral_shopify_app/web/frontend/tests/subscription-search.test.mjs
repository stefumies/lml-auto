import test from 'node:test';
import assert from 'node:assert/strict';
import { createRequire } from 'node:module';
import vm from 'node:vm';
import { fileURLToPath } from 'node:url';
import { build } from 'esbuild';
import { JSDOM } from 'jsdom';

// Exercise the real view and React Query cache, replacing only authenticated
// network access and the unrelated subscription detail screen.
const require = createRequire(import.meta.url);
const dom = new JSDOM('<div id="root"></div>', {
  url: 'https://app.example/subscriptions',
});
globalThis.window = dom.window;
globalThis.document = dom.window.document;
Object.defineProperty(globalThis, 'navigator', {
  value: dom.window.navigator,
  configurable: true,
});
globalThis.HTMLElement = dom.window.HTMLElement;
globalThis.Node = dom.window.Node;
globalThis.Event = dom.window.Event;
globalThis.CustomEvent = dom.window.CustomEvent;
globalThis.MutationObserver = dom.window.MutationObserver;
globalThis.getComputedStyle = dom.window.getComputedStyle;
globalThis.IS_REACT_ACT_ENVIRONMENT = true;
window.matchMedia = () => ({
  matches: false,
  addListener() {},
  removeListener() {},
});
globalThis.ResizeObserver = class {
  observe() {}
  unobserve() {}
  disconnect() {}
};
window.ResizeObserver = globalThis.ResizeObserver;
globalThis.requestAnimationFrame = (fn) => setTimeout(fn, 0);
globalThis.cancelAnimationFrame = clearTimeout;
const React = require('react');
const { createRoot } = require('react-dom/client');
const { act } = require('react-dom/test-utils');
const { QueryClient, QueryClientProvider, setLogger } = require('react-query');
setLogger({ log() {}, warn() {}, error() {} });
const { AppProvider } = require('@shopify/polaris');
const translations = require('@shopify/polaris/locales/en.json');
const bundle = await build({
  entryPoints: [
    fileURLToPath(new URL('../pages/subscriptions.jsx', import.meta.url)),
  ],
  bundle: true,
  platform: 'node',
  format: 'cjs',
  write: false,
  external: [
    'react',
    'react-query',
    '@shopify/polaris',
    'react-i18next',
    'date-fns',
  ],
  plugins: [
    {
      name: 'authenticated-fetch-fixture',
      setup(builder) {
        builder.onResolve(
          { filter: /^(\.\.\/hooks|\.\/useAuthenticatedFetch)$/ },
          () => ({ path: 'auth', namespace: 'fixture' }),
        );
        builder.onLoad({ filter: /.*/, namespace: 'fixture' }, () => ({
          contents: `
      export const useAuthenticatedFetch = () => globalThis.subscriptionSearchFetch;
      export const useAppQuery = () => { throw new Error('Unexpected customer query'); };
    `,
        }));
        builder.onResolve({ filter: /^\.\/subscription$/ }, () => ({
          path: 'detail',
          namespace: 'detail-fixture',
        }));
        builder.onLoad({ filter: /.*/, namespace: 'detail-fixture' }, () => ({
          contents: 'export const Subscription = () => null;',
        }));
      },
    },
  ],
});
const compiled = { exports: {} };
vm.runInNewContext(bundle.outputFiles[0].text, {
  module: compiled,
  exports: compiled.exports,
  require,
  globalThis,
  window,
  document,
  URLSearchParams,
  console,
  setTimeout,
  clearTimeout,
});
const View = compiled.exports.default;
const row = (id, displayName) => ({
  id: `gid://shopify/SubscriptionContract/${id}`,
  status: 'ACTIVE',
  createdAt: '2026-11-03T12:00:00Z',
  nextBillingDate: null,
  customer: { displayName, email: `${displayName.toLowerCase()}@example.com` },
  lines: { nodes: [{ id: 'line', title: 'Lumoral' }] },
});
const page = (nodes, hasNextPage = false, endCursor = null) => ({
  nodes,
  pageInfo: { hasNextPage, endCursor },
});
const response = (body, ok = true) => ({ ok, json: async () => body });
const flush = async (ms = 25) =>
  act(async () => {
    await new Promise((resolve) => setTimeout(resolve, ms));
  });
const until = async (predicate) => {
  for (let i = 0; i < 60 && !predicate(); i += 1) await flush();
  assert.ok(predicate(), document.body.textContent);
};
const input = () => document.querySelector('input[type="search"]');
const type = async (value) =>
  act(async () => {
    Object.getOwnPropertyDescriptor(
      window.HTMLInputElement.prototype,
      'value',
    ).set.call(input(), value);
    input().dispatchEvent(new window.Event('input', { bubbles: true }));
  });

test('focus loads every page; filtering is local; cache, refresh, partial errors and retry work', async () => {
  const calls = [];
  let releaseSecond;
  let failSearch = false;
  let blockSecond = true;
  let secondRows = [row(2, 'Väinö')];
  globalThis.subscriptionSearchFetch = async (url) => {
    calls.push(url);
    if (url.startsWith('/api/subscriptions/search/order-counts'))
      return response({});
    if (url.startsWith('/api/subscriptions/search?')) {
      if (failSearch) return response({}, false);
      if (url.includes('after=next')) {
        if (blockSecond)
          await new Promise((resolve) => {
            releaseSecond = resolve;
          });
        return response(page(secondRows, false));
      }
      return response(page([row(1, 'Anna')], true, 'next'));
    }
    return response({
      data: {
        subscriptionContracts: page([
          { ...row(1, 'Anna'), orders: { nodes: [] } },
        ]),
      },
    });
  };
  const client = new QueryClient({
    defaultOptions: { queries: { retry: false, retryDelay: 1 } },
    logger: { log() {}, warn() {}, error() {} },
  });
  const root = createRoot(document.getElementById('root'));
  const render = (visible = true) =>
    act(async () =>
      root.render(
        React.createElement(
          QueryClientProvider,
          { client },
          React.createElement(
            AppProvider,
            { i18n: translations },
            visible ? React.createElement(View) : null,
          ),
        ),
      ),
    );
  const searchCalls = () =>
    calls.filter((url) => url.startsWith('/api/subscriptions/search?')).length;
  try {
    await render();
    await until(() => document.body.textContent.includes('Anna'));
    assert.equal(searchCalls(), 0, 'search must not fetch before focus');
    await act(async () => input().focus());
    await until(() => Boolean(releaseSecond));
    assert.match(document.body.textContent, /1 subscriptions loaded/);
    await type('vaino');
    assert.match(document.body.textContent, /incomplete/i);
    await act(async () => releaseSecond());
    await until(() => document.body.textContent.includes('1 matches across 2'));
    assert.match(document.body.textContent, /Väinö/);
    const loadedCalls = searchCalls();
    await type('ANNA lumoral');
    assert.match(document.body.textContent, /Anna/);
    assert.doesNotMatch(document.body.textContent, /Väinö/);
    assert.equal(searchCalls(), loadedCalls, 'typing filters locally');
    await type('');
    assert.match(document.body.textContent, /Anna/);

    await render(false);
    await render();
    await act(async () => input().focus());
    await flush();
    assert.equal(
      searchCalls(),
      loadedCalls,
      'fresh cache must survive navigation',
    );

    blockSecond = false;
    failSearch = true;
    const refresh = [...document.querySelectorAll('button')].find(
      (node) => node.textContent === 'Refresh search data',
    );
    await act(async () => refresh.click());
    await until(() =>
      document.body.textContent.includes(
        'Search data could not be fully loaded',
      ),
    );
    assert.match(document.body.textContent, /Results may be incomplete/);
    failSearch = false;
    const retry = [...document.querySelectorAll('button')].find(
      (node) => node.textContent === 'Retry search',
    );
    await act(async () => retry.click());
    await until(() =>
      document.body.textContent.includes('Search ready across 2'),
    );

    const beforeInvalidation = searchCalls();
    await render(false);
    await client.invalidateQueries(['subscription-search']);
    await render();
    assert.equal(
      searchCalls(),
      beforeInvalidation,
      'invalidated cache still waits for focus',
    );
    await act(async () => input().focus());
    await until(
      () =>
        searchCalls() > beforeInvalidation &&
        document.body.textContent.includes('Search ready across 2'),
    );

    secondRows = Array.from({ length: 54 }, (_, i) =>
      row(i + 2, `Customer${i + 2}`),
    );
    const refreshAgain = [...document.querySelectorAll('button')].find(
      (node) => node.textContent === 'Refresh search data',
    );
    await act(async () => refreshAgain.click());
    await until(() =>
      document.body.textContent.includes('Search ready across 55'),
    );
    await type('lumoral');
    assert.equal(document.querySelectorAll('tbody tr').length, 50);
    const beforePaging = searchCalls();
    await act(async () => document.getElementById('nextURL').click());
    assert.equal(document.querySelectorAll('tbody tr').length, 5);
    assert.equal(
      searchCalls(),
      beforePaging,
      'result pagination must stay local',
    );
    await type('anna');
    assert.equal(
      document.querySelectorAll('tbody tr').length,
      1,
      'a changed query resets the result page',
    );
    assert.match(document.body.textContent, /Anna/);
  } finally {
    await act(async () => root.unmount());
    client.clear();
    dom.window.close();
    delete globalThis.subscriptionSearchFetch;
  }
});
