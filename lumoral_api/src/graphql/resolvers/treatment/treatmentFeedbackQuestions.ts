import { dbExpectedTypeToToGqlMap } from '../../../utils/mappers.js';
import { Context } from '../../context';
import { TreatmentFeedbackQuestion } from '../../generated/graphql.js';

export default async function sessionFeedbackQuestions(
  _: unknown,
  __: unknown,
  { customer, dataSources }: Context
): Promise<TreatmentFeedbackQuestion[]> {
  const questions = await dataSources.treatment.findFeedbackQuestions(customer?.locale);
  return questions.map(({ id, question, expectedType, translation }) => ({
    id: id.toString(),
    text: translation?.[0]?.question ?? question,
    expectedType: dbExpectedTypeToToGqlMap[expectedType],
  }));
}
