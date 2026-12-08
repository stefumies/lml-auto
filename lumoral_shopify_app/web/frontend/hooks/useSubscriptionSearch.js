import { useEffect, useState } from 'react';
import { useInfiniteQuery } from 'react-query';
import { useAuthenticatedFetch } from './useAuthenticatedFetch';
import {
  SEARCH_STALE_TIME,
  SUBSCRIPTION_SEARCH_KEY,
} from '../utils/subscriptionSearch';

export const useSubscriptionSearch = () => {
  const [enabled, setEnabled] = useState(false);
  const authenticatedFetch = useAuthenticatedFetch();
  const query = useInfiniteQuery(
    SUBSCRIPTION_SEARCH_KEY,
    async ({ pageParam, signal }) => {
      const params = new URLSearchParams();
      if (pageParam) params.set('after', pageParam);
      const response = await authenticatedFetch(
        `/api/subscriptions/search?${params}`,
        { signal },
      );
      if (!response.ok)
        throw new Error('Unable to load all subscriptions. Please retry.');
      const page = await response.json();
      if (
        !Array.isArray(page.nodes) ||
        typeof page.pageInfo?.hasNextPage !== 'boolean' ||
        (page.pageInfo.hasNextPage &&
          (!page.pageInfo.endCursor || page.pageInfo.endCursor === pageParam))
      ) {
        throw new Error('Incomplete search data. Please retry.');
      }
      return page;
    },
    {
      enabled,
      staleTime: SEARCH_STALE_TIME,
      cacheTime: 10 * 60 * 1000,
      refetchOnWindowFocus: false,
      retry: 2,
      getNextPageParam: (page) =>
        page.pageInfo.hasNextPage ? page.pageInfo.endCursor : undefined,
    },
  );
  const { hasNextPage, isFetching, isError, fetchNextPage } = query;
  useEffect(() => {
    if (enabled && hasNextPage && !isFetching && !isError) fetchNextPage();
  }, [enabled, hasNextPage, isFetching, isError, fetchNextPage]);

  return {
    ...query,
    start: () => {
      setEnabled(true);
      if (enabled && query.isStale && !isFetching) query.refetch();
    },
    retrySearch: () => query.refetch(),
    refresh: () => {
      setEnabled(true);
      if (enabled && !isFetching) query.refetch();
    },
    isComplete: Boolean(query.data) && !hasNextPage && !isFetching && !isError,
    enabled,
  };
};
