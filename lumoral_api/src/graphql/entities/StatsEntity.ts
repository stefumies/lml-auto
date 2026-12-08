import type {
  RequireFields,
  SessionCountStat,
  FeedbackStat,
  SessionStreakStat,
  SessionWeeklyStat,
  StatsResolvers,
  StatsSessionsPerWeekArgs,
  StatsFeedbackArgs,
} from '../generated/graphql.js';
import type { Context } from '../context';
import type { StatsModel } from '../../models';
import { subDays, subMonths } from '../../utils/date.js';

export default class StatsEntity implements StatsResolvers<Context, StatsModel> {
  constructor() {}

  async sessionCount(
    { customerId }: StatsModel,
    __: unknown,
    { dataSources }: Context
  ): Promise<SessionCountStat> {
    const totalSessions = await dataSources.stats.countSessions(customerId);
    const last12Months = await dataSources.stats.countSessions(customerId, {
      from: subMonths(new Date(), 12),
      to: new Date(),
    });
    const last30Days = await dataSources.stats.countSessions(customerId, {
      from: subDays(new Date(), 30),
      to: new Date(),
    });

    return {
      last12Months,
      last30Days,
      totalSessions,
    };
  }

  async feedback(
    { customerId }: StatsModel,
    { input }: RequireFields<StatsFeedbackArgs, 'input'>,
    { dataSources }: Context
  ): Promise<FeedbackStat[]> {
    return await dataSources.stats.findLatestFeedback(customerId, input.last);
  }

  async sessionsPerWeek(
    { customerId }: StatsModel,
    { input }: RequireFields<StatsSessionsPerWeekArgs, 'input'>,
    { dataSources }: Context
  ): Promise<SessionWeeklyStat[]> {
    const result = await dataSources.stats.findSessionsPerWeek(customerId, input.lastWeeks);
    return result.map(({ sessions, week, year }) => ({ week, year, totalSessions: sessions }));
  }

  async sessionStreak(
    { customerId }: StatsModel,
    __: unknown,
    { dataSources }: Context
  ): Promise<SessionStreakStat> {
    const streakInWeeks = await dataSources.stats.findStreak(customerId);
    return { weeks: streakInWeeks };
  }
}
