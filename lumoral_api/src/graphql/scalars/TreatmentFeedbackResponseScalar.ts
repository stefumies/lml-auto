import { GraphQLScalarType } from 'graphql';

export default new GraphQLScalarType({
  name: 'TreatmentFeedbackResponse',
  description: 'TreatmentFeedbackResponse custom scalar type',
  serialize(value) {
    if (['boolean', 'number'].includes(typeof value)) {
      return value;
    }
    throw Error('GraphQL TreatmentFeedbackResponse Scalar serializer expected a boolean or number');
  },
  parseValue(value) {
    if (['boolean', 'number'].includes(typeof value)) {
      return value;
    }
    throw Error('GraphQL TreatmentFeedbackResponse Scalar serializer expected a boolean or number');
  },
});
