import pkg from 'cron-parser';
const { parseExpression } = pkg;
import type { DayOfTheWeekRange } from 'cron-parser';
import type { ScheduleDayWithTime } from '../graphql/generated/graphql.js';
import { startOfWeek, endOfWeek } from './date.js';

function formatDaysOfWeek(daysOfWeek: readonly DayOfTheWeekRange[]): number[] {
  return daysOfWeek.length > 7 ? daysOfWeek.slice(0, 7) : [...daysOfWeek];
}

export function getDaysOfWeekWithTime(expression: string): ScheduleDayWithTime[] {
  const dates = parseExpression(expression, {
    startDate: startOfWeek(new Date()),
    endDate: endOfWeek(new Date()),
  });

  return formatDaysOfWeek(dates.fields.dayOfWeek).map((dayOfWeek) => ({
    dayOfWeek,
    minute: dates.fields.minute[0],
    hour: dates.fields.hour[0],
  }));
}
