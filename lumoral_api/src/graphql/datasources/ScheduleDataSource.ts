import { Locale } from '@prisma/client';
import prisma from '../../db/prisma.js';
import { ScheduleDayWithTime } from '../generated/graphql.js';

type DBScheduleInput = {
  customerId: number;
  schedule: ScheduleDayWithTime[];
};

type DBRescheduleInput = {
  id?: number;
  customerId: number;
  date: Date;
  replacedDate: Date;
};

export default class ScheduleDataSource {
  constructor() {}

  async upsert(input: DBScheduleInput) {
    await prisma.$transaction(async () => {
      await prisma.reschedule.deleteMany({ where: { customerId: input.customerId } });
      await prisma.schedule.deleteMany({ where: { customerId: input.customerId } });
      await Promise.all(
        input.schedule.map(async ({ dayOfWeek, hour, minute }) => {
          const treatmentTime = `${hour.toString().padStart(2, '0')}:${minute
            .toString()
            .padStart(2, '0')}`;
          await prisma.schedule.create({
            data: {
              customerId: input.customerId,
              dayOfWeek: dayOfWeek,
              treatmentTime,
            },
          });
        })
      );
    });
  }

  async findRecommendations(locale: Locale = Locale.en) {
    return await prisma.scheduleRecommendation.findMany({
      where: { active: true },
      select: {
        id: true,
        title: true,
        cronExpression: true,
        translation: {
          where: {
            locale,
          },
          take: 1,
        },
      },
    });
  }

  async reschedule(input: DBRescheduleInput) {
    return await prisma.reschedule.upsert({
      where: {
        id: input.id ?? 0,
      },
      update: {
        date: input.date,
        replacedDate: input.replacedDate,
      },
      create: {
        customerId: input.customerId,
        date: input.date,
        replacedDate: input.replacedDate,
      },
    });
  }

  async findRescheduleByDate(customerId: number, date: Date) {
    return await prisma.reschedule.findFirst({
      where: {
        customerId,
        date,
      },
    });
  }

  async findByCustomerId(customerId: number) {
    return await prisma.schedule.findMany({ where: { customerId } });
  }
}
