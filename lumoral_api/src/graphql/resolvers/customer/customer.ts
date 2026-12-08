import { GraphQLError } from 'graphql';
import type { Context } from '../../context';

export default async function customer(
  _: unknown,
  __: unknown,
  { customer, dataSources }: Context
) {
  if (!customer?.id) {
    throw new GraphQLError('Customer not found');
  }
  return {
    ...customer,
    authProviderData: await dataSources.firebase.getUserById(customer.authProviderId),
  };
}
