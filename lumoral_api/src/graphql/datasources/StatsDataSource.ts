import { Prisma } from '@prisma/client';
import { subWeeks } from '../../utils/date.js';
import prisma from '../../db/prisma.js';
import { FeedbackStat } from '../generated/graphql.js';

export default class StatsDataSource {
  constructor() {}

  async findLatestFeedback(customerId: number, last: number) {
    const result = await prisma.$queryRaw<FeedbackStat[]>(Prisma.sql`
      with last_treatments as (
        select
          t.id,
          t.date
        from
          treatment t
        inner join
          feedback f on f.treatment_id = t.id
        where
          t.customer_id = ${customerId}
        group by
          t.id
        order by
          t.date desc
        limit ${last}
      ),
      grouped_feedback as (
        select
          fq.id,
          fq.tag as tag,
          fq.tag_color as color,
          fq.question_order,
          JSON_AGG(JSON_BUILD_OBJECT('date', lt.date, 'response', f.response) order by lt.date) as feedback
        from
          last_treatments lt
        inner join
          feedback f on f.treatment_id = lt.id
        inner join
          feedback_question fq on fq.id = f.feedback_question_id and fq.active = true
        group by
          fq.id, fq.tag, fq.tag_color, fq.question_order
      )
      select
        coalesce(fqt.tag, gf.tag) as tag,
        gf.color,
        gf.feedback
      from
        grouped_feedback gf
      inner join
        customer c on c.id = ${customerId}
      left join
        feedback_question_translation fqt
        on fqt.feedback_question_id = gf.id and fqt.locale = c.locale
      order by
        gf.question_order asc;
    `);
    return result.map((data) => ({
      ...data,
      feedback: data.feedback.map((feedback) => ({
        ...feedback,
        date: new Date(`${feedback.date}Z`),
      })),
    }));
  }

  async findSessionsPerWeek(customerId: number, last: number) {
    const intervalDate = subWeeks(new Date(), last).toISOString();
    // The session_series statement generates the last [last] weeks
    // so we can show the weeks without sessions if any.
    const result = await prisma.$queryRaw<
      { year: number; week: number; sessions: number }[]
    >(Prisma.sql`
      with session_series as (
        select
          generate_series(
            date_trunc('week', ${intervalDate}::date)::date,
            current_date,
            '1 week'::interval
          )::date as session_date
      )
      select
        DATE_PART('week', ss.session_date) as week,
        DATE_PART('year', ss.session_date) as year,
        COUNT(s.id)::integer as sessions
      from
        session_series ss
      left join
        treatment t
      on
        t.customer_id = ${customerId}
        and date_trunc('week', t.date)::date = ss.session_date
      left join
        session s
      on
        s.treatment_id = t.id
      group by
        year, week
      order by
        year desc, week desc
      limit ${last};
    `);
    return result;
  }
  async findStreak(customerId: number): Promise<number> {
    // The treatment_series statement generates the weeks from the first treatment until now
    // so we can add the weeks without a treatment.
    // The current week is added if it has at least 2 treatments.
    const result = await prisma.$queryRaw<{ weeks: number }[]>(Prisma.sql`
      with treatment_series as (
        select
        generate_series(
          date_trunc('week', MIN(t.date))::date,
          current_date,
          '1 week'::interval
        )::date as treatment_date
        from
          treatment t
        where
          t.customer_id = ${customerId}
      ),
      year_week_counts as (
        select
          TO_CHAR(ts.treatment_date, 'IYYY-IW') as year_week,
          COUNT(s.id)::integer as treatments
        from
          treatment_series ts
        left join
          treatment t
        on
          t.customer_id = ${customerId} and date_trunc('week', t.date)::date = ts.treatment_date
        left join
          session s
        on
          s.treatment_id = t.id
        group by
          year_week
      )
      select
        count(*)::integer as weeks
      from
        year_week_counts yws
      where
        yws.year_week >
          coalesce((select year_week from year_week_counts where treatments < 2 and year_week != TO_CHAR(current_date, 'IYYY-IW') order by year_week desc limit 1), '')
        and yws.treatments > 1;
    `);

    return result.length > 0 ? result[0].weeks : 0;
  }

  async countSessions(customerId: number, args?: { from: Date; to: Date }) {
    return await prisma.session.count({
      where: {
        treatment: {
          customerId: customerId,
        },
        ...(args && { startedAt: { lte: args.to, gte: args.from } }),
      },
    });
  }
}
