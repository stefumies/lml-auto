import type { Context } from '../../context';
import type { Resolvers } from '../../generated/graphql.js';
import customerCreate from './customerCreate.js';
import customerUpdate from './customerUpdate.js';
import customer from './customer.js';
import CustomerEntity from '../../entities/CustomerEntity.js';
import customerDelete from './customerDelete.js';

const resolver: Resolvers<Context> = {
  Query: {
    customer,
  },
  Mutation: {
    customerCreate,
    customerDelete,
    customerUpdate,
  },
  Customer: new CustomerEntity(),
};

export default resolver;
