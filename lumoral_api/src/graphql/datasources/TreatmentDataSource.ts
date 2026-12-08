import { Prisma, type Feedback, type Treatment, Locale } from '@prisma/client';
import { type TreatmentUpsertInput } from '../generated/graphql.js';
import prisma from '../../db/prisma.js';
import { TreatmentModel } from '../../models';
import { mapFeedbackResponseToDb } from '../../utils/mappers.js';

type ExtendedTreatment = Treatment & { feedback: Feedback[]; _count: { session: number } };
type DBTreatmentUpsert = TreatmentUpsertInput & { customerId: number };

export default class TreatmentDataSource {
  constructor() {}

  private async getOrCreateTreatment(customerId: number, date: Date): Promise<ExtendedTreatment> {
    const treatment = await prisma.$queryRaw<{ id: number }[]>(
      Prisma.sql`
        select
          t.id
        from
          customer c
        inner join
          treatment t on t.customer_id = c.id
        where
          c.id = ${customerId}
          and (t.date at time zone 'UTC' at time zone c.time_zone)::date = (${date.toISOString()}::timestamp at time zone 'UTC' at time zone c.time_zone)::date
        limit 1;
      `
    );
    return await prisma.treatment.upsert({
      where: {
        id: treatment.length === 0 ? 0 : treatment[0].id,
      },
      update: {},
      create: {
        customerId,
        date,
      },
      include: {
        _count: {
          select: {
            session: true,
          },
        },
        feedback: true,
      },
    });
  }

  private async upsertSession(
    treatment: ExtendedTreatment,
    date: Date,
    session: TreatmentUpsertInput['session']
  ) {
    // New session from the app
    if (session) {
      const { id, startedAt, finishedAt } = session;
      await prisma.session.upsert({
        where: {
          id: Number(id ?? 0),
          treatmentId: treatment.id,
        },
        update: {
          startedAt,
          finishedAt,
        },
        create: {
          treatmentId: treatment.id,
          startedAt,
          finishedAt,
        },
      });
    }
    // Old treatment set by the user
    // A session is added to keep track in statistics
    if (treatment._count.session === 0 && !session) {
      await prisma.session.create({
        data: { treatmentId: treatment.id, startedAt: date, finishedAt: date },
      });
    }
  }

  private async upsertFeedback(
    treatment: ExtendedTreatment,
    feedback: TreatmentUpsertInput['feedback']
  ) {
    if (!feedback) {
      return;
    }
    // Upsert based on current feedback
    const currentFeedback = Object.fromEntries(
      treatment.feedback.map((current) => [current.feedbackQuestionId, current.id])
    );
    await Promise.all(
      feedback.map(async ({ questionId, response }) => {
        const feedbackQuestionId = Number(questionId);
        const id = currentFeedback[feedbackQuestionId] ?? 0;
        const feedbackResponse = mapFeedbackResponseToDb(response);
        await prisma.feedback.upsert({
          where: {
            id,
          },
          update: {
            response: feedbackResponse,
          },
          create: {
            treatmentId: treatment.id,
            feedbackQuestionId,
            response: feedbackResponse,
          },
        });
      })
    );
  }

  async upsert({ customerId, date, session, feedback = [] }: DBTreatmentUpsert) {
    return await prisma.$transaction(async () => {
      const treatment = await this.getOrCreateTreatment(customerId, date);
      await this.upsertSession(treatment, date, session);
      await this.upsertFeedback(treatment, feedback);
      return treatment;
    });
  }

  async findByRange(customerId: number, from: Date, to: Date): Promise<TreatmentModel[]> {
    return await prisma.$queryRaw<TreatmentModel[]>(Prisma.sql`
      select
        s.treatment_id as id,
        s.schedule_date as date
      from
        customer c 
      inner join
        get_schedule(
          c.id,
          c.time_zone,
          ${from.toISOString()}::timestamp,
          ${to.toISOString()}::timestamp) as s
        on s.id = c.id
      where
        c.id = ${customerId}
      order by
        s.schedule_date asc; 
    `);
  }

  async findLatestDoneTreatment(customerId: number) {
    return await prisma.treatment.findFirst({
      where: {
        customerId,
        session: {
          some: {
            treatmentId: { not: undefined },
          },
        },
      },
      orderBy: {
        date: 'desc',
      },
    });
  }

  async findLatestSession(treatmentId: number) {
    return await prisma.session.findFirst({
      where: { treatmentId },
      orderBy: { finishedAt: 'desc' },
    });
  }

  async findFeedback(treatmentId: number) {
    return await prisma.feedback.findMany({
      where: {
        treatmentId,
      },
      orderBy: {
        feedbackQuestion: {
          questionOrder: 'asc',
        },
      },
    });
  }

  async findFeedbackQuestions(locale: Locale = Locale.en) {
    return await prisma.feedbackQuestion.findMany({
      where: { active: true },
      orderBy: { questionOrder: 'asc' },
      select: {
        id: true,
        question: true,
        questionOrder: true,
        tag: true,
        tagColor: true,
        expectedType: true,
        active: true,
        translation: {
          where: {
            locale,
          },
          take: 1,
        },
      },
    });
  }

  async findFeedbackQuestion(feedbackQuestionId: number, locale: Locale = Locale.en) {
    return await prisma.feedbackQuestion.findUnique({
      where: { id: feedbackQuestionId },
      select: {
        id: true,
        question: true,
        questionOrder: true,
        tag: true,
        tagColor: true,
        expectedType: true,
        active: true,
        translation: {
          where: {
            locale,
          },
          take: 1,
        },
      },
    });
  }
}
