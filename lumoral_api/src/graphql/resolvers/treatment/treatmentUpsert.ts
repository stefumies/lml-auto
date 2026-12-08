import type { Context } from '../../context';
import type {
  MutationTreatmentUpsertArgs,
  RequireFields,
  TreatmentUpsertInput,
} from '../../generated/graphql.js';
import { UserInputError } from '../../errors.js';
import { format } from '../../../utils/date.js';

function validateInput(input: TreatmentUpsertInput) {
  const { date, feedback, session } = input;
  if (!session && !feedback) {
    throw new UserInputError('Invalid input, session or schedule must be provided');
  }

  if (!session) {
    return;
  }

  const { finishedAt, startedAt } = session;
  if (finishedAt.getTime() <= startedAt.getTime()) {
    throw new UserInputError('Invalid finishedAt input, finishedAt must be greater than startedAt');
  }

  if (format(date) !== format(startedAt)) {
    throw new UserInputError('Invalid input, date and startedAt must be the same day');
  }
}

export default async function treatmentUpsert(
  _: unknown,
  { input }: RequireFields<MutationTreatmentUpsertArgs, 'input'>,
  { customer, dataSources }: Context
) {
  validateInput(input);
  const { date, feedback, session } = input;
  const treatment = await dataSources.treatment.upsert({
    customerId: Number(customer?.id),
    date,
    session,
    feedback,
  });

  return { treatment };
}
