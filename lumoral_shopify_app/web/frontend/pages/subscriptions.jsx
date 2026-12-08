import {
  IndexTable,
  LegacyCard,
  Page,
  Text,
  Layout,
  Badge,
  Thumbnail,
  Link,
  Select,
  Banner,
  Button,
  Spinner,
} from '@shopify/polaris';
import { useTranslation } from 'react-i18next';
import React, { useEffect, useMemo, useState } from 'react';
import { useAppQuery, useAuthenticatedFetch } from '../hooks';
import { Subscription } from './subscription';
import { formatReadableDate } from '../utils/utils';
import {
  extractFinalNumber,
  getBillingOutcomeBadge,
  getSubscriptionStatusBadge,
} from '../utils/subscriptionUi.jsx';
import { useQuery } from 'react-query';
import { useSubscriptionSearch } from '../hooks/useSubscriptionSearch';
import {
  filterSubscriptions,
  indexSubscriptionPages,
  SEARCH_PAGE_SIZE,
} from '../utils/subscriptionSearch';

const buildSubscriptionDetailUrl = (subscriptionId) => {
  const returnTo = `${window.location.pathname}${window.location.search}`;
  return `/subscription/?id=${extractFinalNumber(
    subscriptionId,
  )}&returnTo=${encodeURIComponent(returnTo)}`;
};

const SORT_OPTIONS = [
  { label: 'Newest created', value: 'created_at:desc' },
  { label: 'Oldest created', value: 'created_at:asc' },
  { label: 'Status A-Z', value: 'status:asc' },
  { label: 'Status Z-A', value: 'status:desc' },
];

const readableDate = (value) =>
  value && !Number.isNaN(new Date(value).getTime())
    ? formatReadableDate(value)
    : ['—', false];

const EMPTY_CONNECTION = { nodes: [], pageInfo: {} };

const buildSubscriptionsUrl = ({
  first = 50,
  after = null,
  last = null,
  before = null,
  sort = 'created_at:desc',
}) => {
  const params = new URLSearchParams();

  if (last && before !== null) {
    params.set('last', `${last}`);
    params.set('before', `${before}`);
  } else {
    params.set('first', `${first}`);
    if (after !== null) {
      params.set('after', `${after}`);
    }
  }

  const [sortKey, sortOrder] = sort.split(':');
  params.set('sortKey', sortKey);
  params.set('sortOrder', sortOrder);

  return `/api/subscriptions?${params.toString()}`;
};

const TableSubscriptions = ({
  subscriptionContracts,
  loadNext,
  loadPrevious,
  orderCounts,
  countsLoading = false,
  emptyMessage = 'No subscriptions found',
}) => {
  return (
    <IndexTable
      headings={[
        { title: 'Subscription' },
        { title: '' },
        { title: 'Product' },
        { title: 'Order count' },
        { title: 'Created' },
        { title: 'Customer' },
        { title: 'Status' },
        { title: 'Billing outcome' },
        { title: 'Failure reason' },
        { title: 'Retries' },
        { title: 'Next retry' },
        { title: 'Next billing date' },
      ]}
      itemCount={subscriptionContracts.nodes.length}
      selectable={false}
      emptyState={
        <div style={{ padding: '24px' }}>
          <Text as="p">{emptyMessage}</Text>
        </div>
      }
      pagination={{
        hasNext: subscriptionContracts.pageInfo?.hasNextPage,
        hasPrevious: subscriptionContracts.pageInfo?.hasPreviousPage,
        onNext: () => {
          if (loadNext) {
            loadNext();
          }
        },
        onPrevious: () => {
          if (loadPrevious) {
            loadPrevious();
          }
        },
      }}
    >
      {subscriptionContracts.nodes.map(
        (
          {
            id,
            createdAt,
            customer,
            lines,
            nextBillingDate: nextBillingDateIso,
            lastPaymentStatus,
            status,
            failureState,
            orders,
          },
          index,
        ) => {
          const [nextBillingDate, nextBillingDateInPast] =
            readableDate(nextBillingDateIso);
          const image = lines?.nodes?.[0]?.variantImage;
          const orderCount = orderCounts?.[id] ?? orders?.nodes?.length;

          return (
            <IndexTable.Row
              id={id}
              key={id}
              // selected={selectedResources.includes(id)}
              position={index}
            >
              <IndexTable.Cell>
                <Link dataPrimaryLink url={buildSubscriptionDetailUrl(id)}>
                  <Text fontWeight="bold" as="span">
                    {extractFinalNumber(id)}
                  </Text>
                </Link>
              </IndexTable.Cell>
              <IndexTable.Cell>
                {image?.url && (
                  <Thumbnail
                    source={image.url}
                    size="extraSmall"
                    alt={image.altText || lines.nodes[0].title || ''}
                  />
                )}
              </IndexTable.Cell>
              <IndexTable.Cell>
                {lines?.nodes?.map((node, lineIndex) => (
                  <Text
                    key={node.id || lineIndex}
                    variant="bodyMd"
                    fontWeight="regular"
                    as="span"
                  >
                    {node.title}
                  </Text>
                ))}
              </IndexTable.Cell>
              <IndexTable.Cell>
                <Text variant="bodyMd" fontWeight="regular" as="span">
                  {orderCount ?? (countsLoading ? '…' : '—')}
                </Text>
              </IndexTable.Cell>
              <IndexTable.Cell>{readableDate(createdAt)[0]}</IndexTable.Cell>
              <IndexTable.Cell>
                <Text variant="bodyMd" fontWeight="medium" as="span">
                  {customer?.displayName || 'Deleted customer'}{' '}
                </Text>
              </IndexTable.Cell>
              <IndexTable.Cell>
                {getSubscriptionStatusBadge(status)}
              </IndexTable.Cell>
              <IndexTable.Cell>
                {getBillingOutcomeBadge(failureState, lastPaymentStatus)}
              </IndexTable.Cell>
              <IndexTable.Cell>
                <Text as="span" variant="bodySm">
                  {failureState?.errorMessage ?? '—'}
                </Text>
              </IndexTable.Cell>
              <IndexTable.Cell>
                {failureState?.attemptCount ?? '—'}
              </IndexTable.Cell>
              <IndexTable.Cell>
                {failureState?.nextRetryAt
                  ? readableDate(failureState.nextRetryAt)[0]
                  : '—'}
              </IndexTable.Cell>
              <IndexTable.Cell>
                {status === 'ACTIVE' && nextBillingDateInPast ? (
                  <Badge progress="partiallyComplete" tone="warning">
                    {`${nextBillingDate}`}
                  </Badge>
                ) : (
                  nextBillingDate
                )}
              </IndexTable.Cell>
            </IndexTable.Row>
          );
        },
      )}
    </IndexTable>
  );
};

const StoreSubscriptions = () => {
  const [isExporting, setIsExporting] = useState(false);
  const [pagination, setPagination] = useState({ first: 50 });
  const [search, setSearch] = useState('');
  const [sort, setSort] = useState('created_at:desc');
  const [searchPagination, setSearchPagination] = useState({ page: 0 });
  const hasSearch = Boolean(search.trim());
  const url = buildSubscriptionsUrl({ ...pagination, sort });

  const authenticatedFetch = useAuthenticatedFetch();

  const { data, isLoading, isError, isFetching, refetch } = useQuery(
    ['subscriptions', url],
    async ({ signal }) => {
      const response = await authenticatedFetch(url, { signal });
      if (!response.ok) throw new Error('Unable to load subscriptions');
      const body = await response.json();
      if (!body.data?.subscriptionContracts)
        throw new Error('Missing subscriptions');
      return body;
    },
    {
      enabled: !hasSearch,
      refetchOnWindowFocus: false,
      keepPreviousData: true,
    },
  );

  const searchQuery = useSubscriptionSearch();
  const searchIndex = useMemo(
    () => indexSubscriptionPages(searchQuery.data?.pages),
    [searchQuery.data],
  );
  const matches = useMemo(
    () => filterSubscriptions(searchIndex, search, sort),
    [searchIndex, search, sort],
  );
  const localPage =
    searchPagination.search === search && searchPagination.sort === sort
      ? Math.min(
          searchPagination.page,
          Math.max(0, Math.ceil(matches.length / SEARCH_PAGE_SIZE) - 1),
        )
      : 0;
  const visibleMatches = matches.slice(
    localPage * SEARCH_PAGE_SIZE,
    (localPage + 1) * SEARCH_PAGE_SIZE,
  );
  const visibleIds = visibleMatches.map((node) => node.id).join(',');
  const [countIds, setCountIds] = useState('');
  useEffect(() => {
    const timer = setTimeout(
      () => setCountIds(hasSearch ? visibleIds : ''),
      250,
    );
    return () => clearTimeout(timer);
  }, [hasSearch, visibleIds]);
  const countsQuery = useQuery(
    ['subscription-search-order-counts', countIds],
    async ({ signal }) => {
      const params = new URLSearchParams({ ids: countIds });
      const response = await authenticatedFetch(
        `/api/subscriptions/search/order-counts?${params}`,
        { signal },
      );
      if (!response.ok) throw new Error('Unable to load order counts');
      return response.json();
    },
    {
      enabled: hasSearch && Boolean(countIds) && countIds === visibleIds,
      staleTime: 60 * 1000,
      refetchOnWindowFocus: false,
    },
  );
  const normalConnection =
    data?.data?.subscriptionContracts ?? EMPTY_CONNECTION;
  const connection = hasSearch
    ? {
        nodes: visibleMatches,
        pageInfo: {
          hasPreviousPage: localPage > 0,
          hasNextPage: (localPage + 1) * SEARCH_PAGE_SIZE < matches.length,
        },
      }
    : normalConnection;
  const changePage = (direction) => {
    if (hasSearch) {
      setSearchPagination({ search, sort, page: localPage + direction });
    } else if (!isFetching) {
      const page = normalConnection.pageInfo;
      if (direction > 0 && page.hasNextPage)
        setPagination({ first: 50, after: page.endCursor });
      if (direction < 0 && page.hasPreviousPage)
        setPagination({ last: 50, before: page.startCursor });
    }
  };

  const handleExportCSV = async () => {
    setIsExporting(true);
    try {
      const response = await authenticatedFetch(
        '/api/subscriptions/export/csv',
      );
      if (!response.ok) throw new Error('Export failed');

      const blob = await response.blob();
      const downloadUrl = window.URL.createObjectURL(blob);
      const link = document.createElement('a');
      link.href = downloadUrl;
      link.setAttribute('download', `subscriptions_${Date.now()}.csv`);
      document.body.appendChild(link);
      link.click();
      link.remove();
      window.URL.revokeObjectURL(downloadUrl);
    } catch (error) {
      console.error('Error downloading CSV:', error);
    } finally {
      setIsExporting(false);
    }
  };
  return (
    <Page
      title="Subscriptions"
      subtitle="All subscriptions in the store"
      primaryAction={{
        content: 'Export CSV',
        loading: isExporting,
        onAction: handleExportCSV,
      }}
      fullWidth
      compactTitle
    >
      <Layout>
        <Layout.Section>
          <LegacyCard>
            <div
              style={{
                display: 'flex',
                gap: '10px',
                alignItems: 'center',
                padding: '10px',
                flexWrap: 'wrap',
              }}
            >
              <input
                type="search"
                aria-label="Search subscriptions"
                aria-describedby="subscription-search-help"
                value={search}
                onFocus={searchQuery.start}
                onChange={(e) => {
                  setSearch(e.target.value);
                  searchQuery.start();
                }}
                placeholder="Search subscriptions…"
                style={{
                  borderRadius: '5px',
                  borderColor: 'lightgray',
                  padding: '8px',
                  minWidth: '260px',
                  flex: 1,
                }}
              />
              <div style={{ minWidth: '260px' }}>
                <Select
                  label="Sort"
                  labelInline
                  options={SORT_OPTIONS}
                  value={sort}
                  onChange={(value) => {
                    setSort(value);
                    setPagination({ first: 50 });
                  }}
                />
              </div>
              {searchQuery.enabled && (
                <Button
                  onClick={() => {
                    searchQuery.refresh();
                    if (hasSearch && countIds && countIds === visibleIds)
                      countsQuery.refetch();
                  }}
                  disabled={searchQuery.isFetching}
                >
                  Refresh search data
                </Button>
              )}
            </div>
            <div style={{ padding: '0 10px 10px' }}>
              <Text
                as="p"
                variant="bodySm"
                tone="subdued"
                id="subscription-search-help"
              >
                Search by subscription or original order ID, customer, email,
                phone, address, product, SKU, status, billing date, or failure
                details. Combine words to narrow results.
              </Text>
              <div role="status" aria-live="polite">
                {searchQuery.enabled &&
                  (searchQuery.isFetching || searchQuery.hasNextPage) &&
                  !searchQuery.isError && (
                    <Text as="p" variant="bodySm">
                      Loading search data… {searchIndex.length} subscriptions
                      loaded. Results are incomplete.
                    </Text>
                  )}
                {searchQuery.isComplete && (
                  <Text as="p" variant="bodySm">
                    {hasSearch
                      ? `${matches.length} matches across`
                      : 'Search ready across'}{' '}
                    {searchIndex.length} subscriptions.
                  </Text>
                )}
              </div>
            </div>
            {searchQuery.isError && (
              <Banner
                tone="warning"
                title="Search data could not be fully loaded"
                action={{
                  content: 'Retry search',
                  onAction: searchQuery.retrySearch,
                }}
              >
                <p>
                  {searchIndex.length} subscriptions loaded. Results may be
                  incomplete.
                </p>
              </Banner>
            )}
            {!hasSearch && isError && (
              <Banner
                tone="critical"
                title="Unable to load subscriptions"
                action={{ content: 'Retry', onAction: () => refetch() }}
              />
            )}
            {hasSearch && countsQuery.isError && (
              <Banner
                tone="warning"
                title="Some order counts could not be loaded"
                action={{
                  content: 'Retry counts',
                  onAction: () => countsQuery.refetch(),
                }}
              />
            )}
            {!hasSearch && isLoading ? (
              <div style={{ padding: '24px' }}>
                <Spinner
                  size="small"
                  accessibilityLabel="Loading subscriptions"
                />
              </div>
            ) : (
              <TableSubscriptions
                subscriptionContracts={connection}
                loadNext={() => changePage(1)}
                loadPrevious={() => changePage(-1)}
                orderCounts={hasSearch ? countsQuery.data : undefined}
                countsLoading={
                  hasSearch &&
                  (countsQuery.isFetching || countIds !== visibleIds)
                }
                emptyMessage={
                  hasSearch && !searchQuery.isComplete
                    ? 'No matches in the subscriptions loaded so far. Search is incomplete.'
                    : 'No subscriptions found'
                }
              />
            )}
          </LegacyCard>
        </Layout.Section>
      </Layout>
    </Page>
  );
};

const CustomerSubscriptions = ({ customer_id }) => {
  const [isLoading, setIsLoading] = useState(true);
  const { t } = useTranslation();

  const { data, refetch } = useAppQuery({
    url: `/api/subscriptions/${customer_id}`,
    reactQueryOptions: {
      onSuccess: () => {
        setIsLoading(false);
      },
    },
  });

  return (
    <Page fullWidth>
      <Layout>
        <Layout.Section>
          {!isLoading && (
            <LegacyCard
              title={`Subscriptions for ${data.data.customer.displayName}`}
            >
              <TableSubscriptions
                subscriptionContracts={data.data.customer.subscriptionContracts}
                loadNext={null}
              />
            </LegacyCard>
          )}
        </Layout.Section>
      </Layout>
    </Page>
  );
};

const Subscriptions = () => {
  const queryParams = new URLSearchParams(window.location.search);
  const customer_id = queryParams.get('customer_id');
  const id = queryParams.get('id');

  if (id) {
    return <Subscription id={id} />;
  } else if (customer_id) {
    return <CustomerSubscriptions customer_id={customer_id} />;
  } else {
    return <StoreSubscriptions />;
  }
};

export default Subscriptions;
