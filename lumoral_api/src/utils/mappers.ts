import { Locale, type Schedule, FeedbackQuestionExpectedType } from '@prisma/client';
import {
  type ScheduleDayWithTime,
  TreatmentFeedbackQuestionExpectedType,
  LanguageCode,
} from '../graphql/generated/graphql.js';
import type { TreatmentFeedbackResponseModel } from '../models';

export const gqlLanguageCodeToDbMap = {
  [LanguageCode.En]: Locale.en,
  [LanguageCode.Fi]: Locale.fi,
  [LanguageCode.Sv]: Locale.sv,
};

export const dbLanguageCodeToGqlMap = {
  [Locale.en]: LanguageCode.En,
  [Locale.fi]: LanguageCode.Fi,
  [Locale.sv]: LanguageCode.Sv,
};

export const dbExpectedTypeToToGqlMap = {
  [FeedbackQuestionExpectedType.boolean]: TreatmentFeedbackQuestionExpectedType.Boolean,
  [FeedbackQuestionExpectedType.integer]: TreatmentFeedbackQuestionExpectedType.Integer,
};

export function mapDbScheduleToGql(schedule: Schedule): ScheduleDayWithTime {
  const time = schedule.treatmentTime.split(':');
  return {
    dayOfWeek: schedule.dayOfWeek,
    hour: Number(time[0]),
    minute: Number(time[1]),
  };
}

export function mapFeedbackResponseToDb(
  response: TreatmentFeedbackResponseModel
): TreatmentFeedbackResponseModel {
  if (typeof response === 'boolean') {
    return response;
  }
  // 1 is the min value
  if (response < 1) {
    return 1;
  }
  // 10 is the max value
  if (response > 10) {
    return 10;
  }
  return response;
}
