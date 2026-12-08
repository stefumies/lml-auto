import Joi from 'joi';
import { mapDbScheduleToGql } from '../../../utils/mappers.js';
import type { Context } from '../../context';
import type {
  MutationScheduleUpsertArgs,
  RequireFields,
  ScheduleUpsertPayload,
} from '../../generated/graphql.js';
import { UserInputError } from '../../errors.js';

const schema = Joi.object({
  schedule: Joi.array()
    .items(
      Joi.object({
        dayOfWeek: Joi.number().min(0).max(6).required(),
        hour: Joi.number().min(0).max(23).required(),
        minute: Joi.number().min(0).max(59).required(),
      })
    )
    .required(),
});

export default async function scheduleUpsert(
  _: unknown,
  { input }: RequireFields<MutationScheduleUpsertArgs, 'input'>,
  { customer, dataSources }: Context
): Promise<ScheduleUpsertPayload> {
  const validationResult = schema.validate(input);
  if (validationResult.error) {
    throw new UserInputError(validationResult.error.message);
  }

  await dataSources.schedule.upsert({
    customerId: Number(customer?.id),
    schedule: input.schedule,
  });
  const schedule = await dataSources.schedule.findByCustomerId(Number(customer?.id));
  return {
    schedule: {
      daysWithTime: schedule.map((dbSchedule) => mapDbScheduleToGql(dbSchedule)),
    },
  };
}
