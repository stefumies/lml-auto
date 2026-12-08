export const SUBSCRIPTION_SEARCH_KEY = ['subscription-search'];
export const SEARCH_STALE_TIME = 5 * 60 * 1000;
export const SEARCH_PAGE_SIZE = 50;

const normalize = (value) =>
  `${value ?? ''}`
    .normalize('NFKD')
    .replace(/[\u0300-\u036f]/g, '')
    .toLowerCase()
    .replace(/_/g, ' ')
    .replace(/(^|\s)#(?=\d)/g, '$1')
    .replace(/\s+/g, ' ')
    .trim();

const dateTerms = (value) => {
  if (!value) return [];
  const date = new Date(value);
  if (Number.isNaN(date.getTime())) return [];
  return [
    value,
    date.toLocaleDateString('en-GB'),
    date.toLocaleDateString('fi-FI'),
    date.toLocaleDateString('en-US', {
      month: 'short',
      day: 'numeric',
      year: 'numeric',
    }),
    date.toLocaleDateString('en-US', {
      month: 'short',
      day: 'numeric',
      year: '2-digit',
    }),
  ];
};

const billingOutcome = ({ failureState, lastPaymentStatus }) => {
  if (!failureState) return lastPaymentStatus || 'resolved';
  return (
    {
      CHALLENGED: 'requires action',
      CANCELLED_AFTER_RETRIES: 'cancelled after retries',
    }[failureState.status] || failureState.status
  );
};

// Explicit fields keep image URLs and internal action URLs out of matches.
export const buildSubscriptionSearchText = (contract) => {
  const customer = contract.customer;
  const address = customer?.defaultAddress;
  const failure = contract.failureState;
  return normalize(
    [
      contract.id,
      contract.status,
      contract.lastPaymentStatus,
      billingOutcome(contract),
      contract.note,
      contract.originOrder?.id,
      contract.originOrder?.name,
      customer?.id,
      customer?.displayName,
      customer?.email,
      customer?.phone,
      ...Object.values(address ?? {}),
      ...dateTerms(contract.createdAt),
      ...dateTerms(contract.updatedAt),
      ...dateTerms(contract.nextBillingDate),
      ...dateTerms(failure?.nextRetryAt),
      failure?.status,
      failure?.errorCode,
      failure?.errorMessage,
      failure?.attemptCount,
      contract.billingPolicy?.interval,
      contract.billingPolicy?.intervalCount,
      ...(contract.lines?.nodes ?? []).flatMap((line) => [
        line.id,
        line.title,
        line.variantTitle,
        line.sku,
        line.productId,
        line.variantId,
        line.sellingPlanName,
        line.quantity,
        line.currentPrice?.amount,
        line.currentPrice?.currencyCode,
      ]),
    ]
      .filter((value) => value !== undefined && value !== null && value !== '')
      .join(' '),
  );
};

const indexedContracts = new WeakMap();

export const indexSubscriptionPages = (pages = []) => {
  const contracts = new Map();
  for (const page of pages) {
    for (const contract of page.nodes) contracts.set(contract.id, contract);
  }
  return [...contracts.values()].map((contract) => {
    let entry = indexedContracts.get(contract);
    if (!entry) {
      entry = { contract, text: buildSubscriptionSearchText(contract) };
      indexedContracts.set(contract, entry);
    }
    return entry;
  });
};

export const filterSubscriptions = (index, search, sort) => {
  const terms = normalize(search).split(' ').filter(Boolean);
  const [key, direction] = sort.split(':');
  const multiplier = direction === 'asc' ? 1 : -1;
  return index
    .filter(({ text }) => terms.every((term) => text.includes(term)))
    .map(({ contract }) => contract)
    .sort((a, b) => {
      const comparison =
        key === 'status'
          ? a.status.localeCompare(b.status)
          : a.createdAt.localeCompare(b.createdAt);
      return multiplier * comparison || a.id.localeCompare(b.id);
    });
};
