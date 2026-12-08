import { GraphQLScalarType } from 'graphql';
import { isValidUTC } from '../../utils/date.js';
import { UserInputError } from '../errors.js';

export default new GraphQLScalarType({
  name: 'Date',
  description: 'Date custom scalar type',
  serialize(value) {
    if (value instanceof Date) {
      return value.toISOString();
    }
    if (typeof value === 'string' && isValidUTC(value)) {
      return value;
    }
    throw Error('GraphQL Date Scalar serializer expected a `Date` object or valid UTC');
  },
  parseValue(value) {
    if (typeof value === 'string') {
      return isValidUTC(value) ? new Date(value) : new UserInputError('Invalid date');
    }
    throw new UserInputError('GraphQL Date Scalar parser expected a `string`');
  },
});
