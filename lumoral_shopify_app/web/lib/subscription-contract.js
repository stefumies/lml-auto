const CREATE_DRAFT = `
mutation createDraft(
  $contractId: ID!
) {
  subscriptionContractUpdate(
    contractId: $contractId
  ) {
    draft {
      id
    }
    userErrors {
      field
      message
    }
  }
}
`;

const UPDATE_STATUS = `
mutation pauseDraft(
  $draftId: ID!,
  $status: SubscriptionContractSubscriptionStatus!
) {
  subscriptionDraftUpdate(
    draftId: $draftId,
    input: {
      status: $status
  }) {
    draft {
      id
      status
      nextBillingDate
    }
    userErrors {
      code
      field
      message
    }
  }
}
`;

const COMMIT_DRAFT = `
mutation commitContract(
  $draftId: ID!
) {
  subscriptionDraftCommit(draftId: $draftId) {
    contract {
      id
      status
    }
    userErrors {
      field
      message
    }
  }
}
`;

const updateContractStatus = async (client, contractId, status) => {
  const draft = await client.request(CREATE_DRAFT, {
    variables: { contractId },
  });

  const draftId = draft?.data?.subscriptionContractUpdate?.draft?.id;
  if (!draftId) {
    return draft;
  }

  const updatedDraft = await client.request(UPDATE_STATUS, {
    variables: {
      draftId,
      status,
    },
  });

  const userErrors =
    updatedDraft?.data?.subscriptionDraftUpdate?.userErrors ?? [];
  if (userErrors.length > 0) {
    return updatedDraft;
  }

  return client.request(COMMIT_DRAFT, {
    variables: { draftId },
  });
};

export { updateContractStatus };
