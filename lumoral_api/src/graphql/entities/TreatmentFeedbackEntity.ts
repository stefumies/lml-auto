import { GraphQLError } from 'graphql';
import type { TreatmentFeedbackModel, TreatmentFeedbackResponseModel } from '../../models';
import type { Context } from '../context';
import type { TreatmentFeedbackResolvers } from '../generated/graphql.js';
import { dbExpectedTypeToToGqlMap } from '../../utils/mappers.js';

export default class TreatmentFeedbackEntity
  implements TreatmentFeedbackResolvers<Context, TreatmentFeedbackModel>
{
  constructor() {}

  id({ id }: TreatmentFeedbackModel) {
    return id.toString();
  }

  async question(
    { feedbackQuestionId }: TreatmentFeedbackModel,
    _: unknown,
    { customer, dataSources }: Context
  ) {
    const feedbackQuestion = await dataSources.treatment.findFeedbackQuestion(
      feedbackQuestionId,
      customer?.locale
    );

    if (!feedbackQuestion) {
      throw new GraphQLError(`Could not find the question ${feedbackQuestionId}`);
    }
    return {
      id: feedbackQuestion.id.toString(),
      text: feedbackQuestion.translation?.[0]?.question ?? feedbackQuestion.question,
      expectedType: dbExpectedTypeToToGqlMap[feedbackQuestion.expectedType],
    };
  }

  response({ response }: TreatmentFeedbackModel) {
    return response as unknown as TreatmentFeedbackResponseModel;
  }
}
