import {
  isValid,
  startOfWeek,
  endOfWeek,
  differenceInDays,
  subMonths,
  subDays,
  subWeeks,
  addMonths,
  format as dateFnsFormat,
  parseISO,
} from 'date-fns';

export {
  addMonths,
  isValid,
  startOfWeek,
  endOfWeek,
  subMonths,
  subWeeks,
  subDays,
  differenceInDays,
};

export function format(date: Date, format?: string): string {
  return dateFnsFormat(date, format ?? 'yyyy/MM/dd');
}

export function isValidUTC(dateString: string): boolean {
  const date = parseISO(dateString);
  return isValid(date);
}
