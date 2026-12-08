import type { Context } from '../../context';
import type { ScheduleRecommendation } from '../../generated/graphql.js';
import { getDaysOfWeekWithTime } from '../../../utils/schedule.js';

export default async function scheduleRecommendations(
  _: unknown,
  __: unknown,
  { customer, dataSources }: Context
): Promise<ScheduleRecommendation[]> {
  const treatments = await dataSources.schedule.findRecommendations(customer?.locale);
  return treatments.map(({ id, title, cronExpression, translation }) => ({
    id: id.toString(),
    title: translation?.[0]?.title ?? title,
    daysWithTime: getDaysOfWeekWithTime(cronExpression),
  }));
}
