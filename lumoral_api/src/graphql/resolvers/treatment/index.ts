import type { Context } from '../../context';
import type { Resolvers } from '../../generated/graphql.js';
import TreatmentEntity from '../../entities/TreatmentEntity.js';
import TreatmentSessionEntity from '../../entities/TreatmentSessionEntity.js';
import treatmentFeedbackQuestions from './treatmentFeedbackQuestions.js';
import TreatmentFeedbackEntity from '../../entities/TreatmentFeedbackEntity.js';
import treatmentUpsert from './treatmentUpsert.js';

const resolver: Resolvers<Context> = {
  Query: {
    treatmentFeedbackQuestions,
  },
  Mutation: {
    treatmentUpsert,
  },
  Treatment: new TreatmentEntity(),
  TreatmentSession: new TreatmentSessionEntity(),
  TreatmentFeedback: new TreatmentFeedbackEntity(),
};

export default resolver;
