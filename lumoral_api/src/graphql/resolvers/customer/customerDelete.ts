import type { Context } from '../../context';
import { UserInputError } from '../../errors.js';
import type { MutationCustomerDeleteArgs, RequireFields } from '../../generated/graphql.js';

export default async function customerDelete(
  _: unknown,
  { input }: RequireFields<MutationCustomerDeleteArgs, 'input'>,
  { customer, dataSources }: Context
) {
  if (!customer || customer.authProviderId !== input.authProviderId) {
    throw new UserInputError('Invalid input, the ID provided is not valid');
  }

  await Promise.all([
    dataSources.firebase.deleteUser(customer.authProviderId),
    dataSources.customer.delete(customer.id),
  ]);

  return {
    id: customer.id.toString(),
  };
}
