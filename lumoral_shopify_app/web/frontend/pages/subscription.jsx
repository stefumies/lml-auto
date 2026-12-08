import {
  IndexTable,
  LegacyCard,
  Card,
  BlockStack,
  Page,
  Text,
  Layout,
  Badge,
  Thumbnail,
  Link,
  Spinner,
  Box,
  Button,
  Tooltip,
} from '@shopify/polaris';
import { Modal } from '@shopify/app-bridge-react';
import { useTranslation } from 'react-i18next';
import { useAppQuery } from '../hooks';
import React, { useState, useCallback } from 'react';
import { useNavigate } from 'react-router-dom';
import { useQueryClient } from 'react-query';
import { SUBSCRIPTION_SEARCH_KEY } from '../utils/subscriptionSearch';
import { formatReadableDate } from '../utils/utils';
import {
  extractFinalNumber,
  getFailureBadge,
  getSubscriptionStatusBadge,
} from '../utils/subscriptionUi.jsx';

const getCreateOrderDisabledReason = (
  subscriptionContract,
  failureState,
  t,
) => {
  if (failureState?.status === 'PENDING') {
    return t('SubscriptionPage.createOrderDisabledPending');
  }

  if (failureState?.status === 'CHALLENGED') {
    return t('SubscriptionPage.createOrderDisabledChallenged');
  }

  if (failureState?.status === 'CANCELLED_AFTER_RETRIES') {
    return t('SubscriptionPage.createOrderDisabledCancelledAfterRetries');
  }

  if (subscriptionContract.status !== 'ACTIVE') {
    return t('SubscriptionPage.createOrderDisabledInactive');
  }

  return null;
};

const Subscription = ({ id }) => {
  const [isLoading, setIsLoading] = useState(true);
  const { t } = useTranslation();
  const [createOpen, setCreateOpen] = useState(false);
  const [billingDateValue, setBillingDateValue] = useState('');
  const navigate = useNavigate();
  const queryClient = useQueryClient();
  const invalidateLists = () => {
    queryClient.invalidateQueries(SUBSCRIPTION_SEARCH_KEY);
    queryClient.invalidateQueries(['subscription-search-order-counts']);
    queryClient.invalidateQueries(['subscriptions']);
  };

  const {
    data,
    refetch,
  } = useAppQuery({
    url: `/api/subscription/${id}`,
    reactQueryOptions: {
      onSuccess: () => {
        setIsLoading(false);
      },
    },
  });

  const {
    refetch: refetchCreateOrder,
    isLoading: isOrderLoading,
  } = useAppQuery({
    url: `/api/subscription/create_order/${id}`,
    reactQueryOptions: {
      onSuccess: (response) => {
        setCreateOpen(false);
        invalidateLists();
        console.log('Order creation successful, now refetching...');
        refetch()
          .then((data) => {
            console.log('Refetch completed');
          })
          .catch((error) => {
            console.error('Refetch error:', error);
          });
      },
      enabled: false,
    },
  });

  const {
    refetch: pauseSubscription,
  } = useAppQuery({
    url: `/api/subscription/change_status/${id}/PAUSED`,
    reactQueryOptions: {
      onSuccess: (response) => {
        console.log('Contract paused', response);
        invalidateLists();
        refetch();
      },
      enabled: false,
    },
  });

  const {
    refetch: activateSubscription,
  } = useAppQuery({
    url: `/api/subscription/change_status/${id}/ACTIVE`,
    reactQueryOptions: {
      onSuccess: (response) => {
        console.log('Contract activated', response);
        invalidateLists();
        refetch();
      },
      enabled: false,
    },
  });

  const {
    refetch: cancelSubscription,
  } = useAppQuery({
    url: `/api/subscription/change_status/${id}/CANCELLED`,
    reactQueryOptions: {
      onSuccess: (response) => {
        console.log('Contract cancelled', response);
        invalidateLists();
        refetch();
      },
      enabled: false,
    },
  });

  const {
    refetch: resolvePendingBillingState,
  } = useAppQuery({
    url: `/api/subscription/resolve_pending/${id}`,
    reactQueryOptions: {
      onSuccess: () => {
        invalidateLists();
        refetch();
      },
      enabled: false,
    },
  });

  const {
    refetch: resolvePendingBillingStateToFailure,
  } = useAppQuery({
    url: `/api/subscription/resolve_pending_to_failure/${id}`,
    reactQueryOptions: {
      onSuccess: () => {
        invalidateLists();
        refetch();
      },
      enabled: false,
    },
  });

  const {
    refetch: changeBillingDate,
    isLoading: isBillingDateLoading,
  } = useAppQuery({
    url: `/api/subscription/change_billing_date/${id}?date=${billingDateValue || data?.data?.subscriptionContract?.nextBillingDate?.slice(0, 10) || ''
      }`,
    reactQueryOptions: {
      onSuccess: () => {
        invalidateLists();
        refetch();
      },
      enabled: false,
    },
  });

  const createOrder = useCallback(() => {
    refetchCreateOrder();
  }, [refetchCreateOrder]);

  const subscriptionContract = data?.data?.subscriptionContract;
  const failureState = subscriptionContract?.failureState ?? null;
  const isDevelopmentEnvironment =
    data?.meta?.isDevelopmentEnvironment === true;

  if (isLoading || !subscriptionContract) {
    return <Spinner accessibilityLabel="Spinner example" size="large" />;
  }

  const createOrderDisabledReason = getCreateOrderDisabledReason(
    subscriptionContract,
    failureState,
    t,
  );
  const isCreateOrderDisabled = Boolean(createOrderDisabledReason);

  const [nextBillingDate, nextBillingDateInPast] = formatReadableDate(
    subscriptionContract.nextBillingDate,
  );

  const normalizedBillingDateValue =
    billingDateValue ||
    subscriptionContract.nextBillingDate?.slice(0, 10) ||
    '';
  const statusActions = [];

  if (subscriptionContract.status === 'ACTIVE') {
    statusActions.push({
      content: 'Pause',
      onAction: () => {
        pauseSubscription();
      },
    });
  }

  if (subscriptionContract.status === 'PAUSED') {
    statusActions.push({
      content: 'Continue',
      onAction: () => {
        activateSubscription();
      },
    });
  }

  if (subscriptionContract.status !== 'CANCELLED') {
    statusActions.push({
      content: 'Cancel',
      onAction: () => {
        cancelSubscription();
      },
    });
  }

  if (failureState?.status === 'PENDING') {
    statusActions.push({
      content: t('SubscriptionPage.resolvePendingToSuccess'),
      onAction: () => {
        resolvePendingBillingState();
      },
    });
    statusActions.push({
      content: t('SubscriptionPage.resolvePendingToFailure'),
      onAction: () => {
        resolvePendingBillingStateToFailure();
      },
    });
  }

  if (subscriptionContract) {
    const queryParams = new URLSearchParams(window.location.search);
    const returnTo = queryParams.get('returnTo') || '/subscriptions';

    return (
      <Page
        backAction={{
          content: 'Subscriptions',
          onAction: () => {
            navigate(returnTo);
          },
        }}
        title={`#${extractFinalNumber(subscriptionContract.id)}`}
        titleMetadata={getSubscriptionStatusBadge(subscriptionContract.status)}
        subtitle={`Lumoral app ref #${subscriptionContract.customAttributes[0].value}`}
        compactTitle
        fullWidth
        actionGroups={[
          {
            title: 'More actions',
            actions: statusActions,
          },
        ]}
      >
        <Layout>
          <Layout.Section>
            <BlockStack gap="400">
              <Card>
                <BlockStack gap="400">
                  <Text as="h2" variant="headingSm">
                    Lines
                  </Text>
                  <Box
                    borderColor="border"
                    borderWidth="025"
                    borderRadius="100"
                    padding="300"
                  >
                    {subscriptionContract.lines.nodes.map((line) => {
                      return (
                        <div
                          style={{
                            display: 'flex',
                            flexFlow: 'row',
                            gap: '15px',
                          }}
                          key={line.title}
                        >
                          <div>
                            <Thumbnail
                              source={line.variantImage.url}
                              size="medium"
                              alt={line.variantImage.altText}
                            />
                          </div>
                          <div
                            style={{
                              display: 'flex',
                              flexFlow: 'column',
                              gap: '5px',
                              flex: '1 1 0',
                            }}
                          >
                            <Link>
                              <Text fontWeight="bold" as="span">
                                {line.title}
                              </Text>
                            </Link>
                            <div style={{ display: 'inline' }}>
                              <Badge>{line.variantTitle}</Badge>
                            </div>
                            <div style={{ marginTop: 7 }}>
                              <Text as={'p'}>{line.sellingPlanName}</Text>
                            </div>
                          </div>
                          <div>
                            <Text as={'p'}>
                              €{line.currentPrice.amount}
                              {` × `}
                              {line.quantity}
                              {` = `} €
                              {line.currentPrice.amount * line.quantity}
                            </Text>
                          </div>
                        </div>
                      );
                    })}
                  </Box>

                  <Text as="p" variant="bodyMd">
                    Next billing date:{` `}
                    {nextBillingDateInPast ? (
                      <Badge progress="partiallyComplete" tone="warning">
                        {`${nextBillingDate}`}
                      </Badge>
                    ) : (
                      <Badge tone="info">{`${nextBillingDate}`}</Badge>
                    )}
                  </Text>

                  {isDevelopmentEnvironment && (
                    <div
                      style={{
                        display: 'flex',
                        gap: '10px',
                        alignItems: 'end',
                      }}
                    >
                      <div>
                        <Text as="p" variant="bodySm">
                          Change next billing date
                        </Text>
                        <input
                          type="date"
                          value={normalizedBillingDateValue}
                          onChange={(event) => {
                            setBillingDateValue(event.target.value);
                          }}
                          style={{
                            borderRadius: '5px',
                            borderColor: 'lightgray',
                            padding: '6px',
                          }}
                        />
                      </div>
                      <Button
                        onClick={() => {
                          changeBillingDate();
                        }}
                        loading={isBillingDateLoading}
                        disabled={!normalizedBillingDateValue}
                      >
                        Update date
                      </Button>
                    </div>
                  )}

                  <Text as="p" variant="bodyMd">
                    Billing state: {getFailureBadge(failureState)}
                  </Text>

                  <Text as="p" variant="bodyMd">
                    Total amount of orders: {subscriptionContract.orders.nodes.length}
                  </Text>

                  <div>
                    {isCreateOrderDisabled ? (
                      <Tooltip content={createOrderDisabledReason}>
                        <span>
                          <Button disabled>Create order</Button>
                        </span>
                      </Tooltip>
                    ) : (
                      <Button
                        primary
                        loading={isOrderLoading}
                        onClick={() => {
                          setCreateOpen(true);
                        }}
                      >
                        Create order
                      </Button>
                    )}
                  </div>

                  <Modal
                    title="Create order"
                    message="Are you sure you want to create a new order? The next billing date only moves forward after a confirmed successful billing attempt."
                    open={createOpen}
                    primaryAction={{
                      content: 'Yes',
                      loading: isOrderLoading,
                      onAction: () => {
                        createOrder();
                      },
                    }}
                    secondaryActions={[
                      {
                        content: 'No',
                        onAction: () => {
                          setCreateOpen(false);
                        },
                      },
                    ]}
                    onClose={() => {
                      setCreateOpen(false);
                    }}
                  />
                </BlockStack>
              </Card>

              <BlockStack gap="200">
                <Text as="h2" variant="headingSm">
                  Last 15 orders
                </Text>
                <LegacyCard>
                  <IndexTable
                    headings={[
                      { title: 'Order' },
                      { title: 'Created' },
                      { title: 'Fulfillable' },
                    ]}
                    itemCount={subscriptionContract.orders.nodes.length}
                    selectable={false}
                  >
                    {subscriptionContract.orders.nodes.map((order, index) => {
                      return (
                        <IndexTable.Row
                          id={order.id}
                          key={order.id}
                          // selected={selectedResources.includes(id)}
                          position={index}
                        >
                          <IndexTable.Cell>
                            <Link dataPrimaryLink url={``}>
                              <Text fontWeight="bold" as="span">
                                #{extractFinalNumber(order.id)}
                              </Text>
                            </Link>
                          </IndexTable.Cell>
                          <IndexTable.Cell>
                            {formatReadableDate(order.createdAt)}
                          </IndexTable.Cell>
                          <IndexTable.Cell>
                            {order.fulfillable ? `yes` : `no`}
                          </IndexTable.Cell>
                        </IndexTable.Row>
                      );
                    })}
                  </IndexTable>
                </LegacyCard>
              </BlockStack>
            </BlockStack>
          </Layout.Section>
          <Layout.Section variant="oneThird">
            <Card>
              <BlockStack gap="400">
                <BlockStack gap="200">
                  <Text as="h2" variant="headingSm">
                    Billing status
                  </Text>
                  <Text as="p" variant="bodyMd">
                    Current state: {getFailureBadge(failureState)}
                  </Text>
                  <Text as="p" variant="bodyMd">
                    Retry count: {failureState?.attemptCount ?? 0}
                  </Text>
                  {failureState?.errorCode && (
                    <Text as="p" variant="bodyMd">
                      Error code: {failureState.errorCode}
                    </Text>
                  )}
                  {failureState?.errorMessage && (
                    <Text as="p" variant="bodyMd">
                      Reason: {failureState.errorMessage}
                    </Text>
                  )}
                  {failureState?.nextRetryAt && (
                    <Text as="p" variant="bodyMd">
                      Next retry:{' '}
                      {formatReadableDate(failureState.nextRetryAt)[0]}
                    </Text>
                  )}
                  {failureState?.cancelledAt && (
                    <Text as="p" variant="bodyMd">
                      Cancelled at:{' '}
                      {formatReadableDate(failureState.cancelledAt)[0]}
                    </Text>
                  )}
                  {failureState?.nextActionUrl && (
                    <Text as="p" variant="bodyMd">
                      Action URL:{' '}
                      <Link
                        url={failureState.nextActionUrl}
                        removeUnderline={false}
                      >
                        open confirmation
                      </Link>
                    </Text>
                  )}
                </BlockStack>
                <BlockStack gap="200">
                  <Text as="h2" variant="headingSm">
                    Customer
                  </Text>
                  <Text as="p" variant="bodyMd">
                    {subscriptionContract.customer.displayName}
                    <br />
                    {subscriptionContract.customer.email}
                  </Text>
                </BlockStack>
              </BlockStack>
            </Card>
          </Layout.Section>
        </Layout>
      </Page>
    );
  }

  return <p>Error</p>;
};

const SubscriptionPage = () => {
  const queryParams = new URLSearchParams(window.location.search);
  const id = queryParams.get('id');

  if (id) {
    return <Subscription id={id} />;
  }

  return (
    <Page fullWidth>
      <Spinner accessibilityLabel="Spinner example" size="large" />
    </Page>
  );
};

export { Subscription, SubscriptionPage };
export default SubscriptionPage;
