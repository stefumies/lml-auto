import type { Context } from '../context';
import type { Resolvers } from '../generated/graphql.js';
import dateScalar from '../scalars/DateScalar.js';
import treatmentFeedbackResponseScalar from '../scalars/TreatmentFeedbackResponseScalar.js';

const resolver: Resolvers<Context> = {
  Date: dateScalar,
  TreatmentFeedbackResponse: treatmentFeedbackResponseScalar,
};

export default resolver;
