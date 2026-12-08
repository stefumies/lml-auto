import React from 'react';
import { Badge } from '@shopify/polaris';

const extractFinalNumber = (url) => {
  const parts = url.split('/');
  return parts[parts.length - 1];
};

const getFailureBadge = (failureState) => {
  if (!failureState) {
    return <Badge tone="success">resolved</Badge>;
  }

  if (failureState.status === 'PENDING') {
    return <Badge tone="attention">pending</Badge>;
  }

  if (failureState.status === 'CHALLENGED') {
    return <Badge tone="warning">requires action</Badge>;
  }

  if (failureState.status === 'CANCELLED_AFTER_RETRIES') {
    return <Badge tone="critical">cancelled after retries</Badge>;
  }

  return <Badge tone="critical">failed</Badge>;
};

const getBillingOutcomeBadge = (failureState, lastPaymentStatus) => {
  if (failureState) {
    return getFailureBadge(failureState);
  }

  if (!lastPaymentStatus) {
    return <Badge tone="success">resolved</Badge>;
  }

  return (
    <Badge tone={lastPaymentStatus === 'FAILED' ? 'critical' : 'success'}>
      {`${lastPaymentStatus}`.toLowerCase()}
    </Badge>
  );
};

const getSubscriptionStatusBadge = (status) => {
  if (status === 'ACTIVE') {
    return <Badge tone="success">active</Badge>;
  }

  if (status === 'PAUSED') {
    return <Badge tone="warning">paused</Badge>;
  }

  if (status === 'CANCELLED') {
    return <Badge tone="critical">cancelled</Badge>;
  }

  return <Badge>{`${status}`.toLowerCase()}</Badge>;
};

export {
  extractFinalNumber,
  getBillingOutcomeBadge,
  getFailureBadge,
  getSubscriptionStatusBadge,
};
