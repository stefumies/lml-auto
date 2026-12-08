import type { Context } from '../../context';
import type { MutationRescheduleArgs, RequireFields } from '../../generated/graphql.js';
import { addMonths, format, subMonths } from '../../../utils/date.js';
import { UserInputError } from '../../errors.js';

export default async function reschedule(
  _: unknown,
  { input }: RequireFields<MutationRescheduleArgs, 'input'>,
  context: Context
) {
  const { customer, dataSources } = context;
  const customerId = Number(customer?.id);
  const { newDate, currentDate } = input;
  const rangeDate = currentDate.getTime() > newDate.getTime() ? newDate : currentDate;

  const treatments = await dataSources.treatment.findByRange(
    customerId,
    subMonths(rangeDate, 1),
    addMonths(rangeDate, 1)
  );

  const currentDateTreatment = treatments.find(
    (treatment) => format(treatment.date) === format(currentDate)
  );
  // Current date is the value used to keep track of rescheduled sessions
  if (!currentDateTreatment) {
    throw new UserInputError('Invalid currentDate input, the current date must be in schedule');
  }

  if (currentDateTreatment.id) {
    throw new UserInputError('Invalid currentDate input, it has a session already');
  }

  const currentReschedule = await dataSources.schedule.findRescheduleByDate(
    customerId,
    currentDateTreatment.date
  );

  const reschedule = await dataSources.schedule.reschedule({
    id: currentReschedule?.id,
    customerId: customerId,
    date: newDate,
    replacedDate: currentReschedule ? currentReschedule.replacedDate : currentDateTreatment.date,
  });

  return {
    reschedule: {
      id: reschedule.id.toString(),
      oldDate: currentDateTreatment.date,
      currentDate: reschedule.date,
    },
  };
}
