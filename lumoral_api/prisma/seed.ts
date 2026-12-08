import { PrismaClient, FeedbackQuestionExpectedType, Prisma, Locale } from '@prisma/client';
const prisma = new PrismaClient();

/**
 * This function generates the customer schedule
 * @returns string
 */
function getScheduleFunctionQuery() {
  return Prisma.sql`  
    create or replace
    function get_schedule(
        customer_id_param integer,
        customer_time_zone_param text,
        from_param timestamp,
        to_param timestamp
    ) returns table (
        id integer,
        schedule_date timestamp,
        treatment_id integer
    ) as $$
    begin
        return query
        -- generate dates using the customer schedule time
        with generated_dates as (
            select
                s.day_of_week,
                s.treatment_time,
                generate_series(
                    case
                    when from_param::date > s.created_at::date
                    then from_param::date + s.treatment_time::time
                    else s.created_at::date + s.treatment_time::time
                    end,
                    to_param::date + s.treatment_time::time,
                    interval '1 day'
                )::timestamp as generated_date
            from
                customer c
            inner join
                schedule s on
                s.customer_id = c.id
            where
                c.id = customer_id_param
        ),
        -- filter dates by selected days of week and convert those dates using the customer time zone  
        schedule_dates as (
            select
                (gd.generated_date at time zone customer_time_zone_param at time zone 'UTC') as schedule_date
            from
                generated_dates gd
            where
                extract('dow'
                from
                    gd.generated_date) = gd.day_of_week
                and gd.generated_date::time = gd.treatment_time::time
        ),
        -- get the treatments for the specified dates
        range_treatments as (
            select
                t.id,
                t.date
            from
                treatment t
            where
                t.date between from_param and to_param
                and t.customer_id = customer_id_param
        )
        -- returns the schedule (treatment_id is added only if a session was done that day)
        select
            customer_id_param as id,
            coalesce(rt.date, r.date, sd.schedule_date) as schedule_date,
            rt.id as treatment_id
        from
            schedule_dates sd
        left join
            reschedule r on
            r.replaced_date = sd.schedule_date
            and r.customer_id = customer_id_param
        full join
            range_treatments rt on
            (rt.date at time zone 'UTC' at time zone customer_time_zone_param)::date = (coalesce(r.date, sd.schedule_date) at time zone 'UTC' at time zone customer_time_zone_param)::date;
    end;
    $$ language plpgsql;
  `;
}

async function truncateTable(tableName: string): Promise<void> {
  await prisma.$queryRawUnsafe(`Truncate "${tableName}" restart identity cascade;`);
}

async function main() {
  await prisma.$executeRaw(getScheduleFunctionQuery());
  const questions = [
    {
      question: 'How clean are your teeth?',
      questionOrder: 1,
      tag: 'Cleanliness',
      tagColor: '#36B950',
      expectedType: FeedbackQuestionExpectedType.integer,
      translations: {
        [Locale.fi]: {
          question: 'Kuinka puhtaat hampaasi ovat?',
          tag: 'Puhtaus',
        },
        [Locale.sv]: {
          question: 'Hur rena är dina tänder',
          tag: 'Renhet',
        },
      },
    },
    {
      question: 'How fresh is your mouth?',
      questionOrder: 2,
      tag: 'Freshness',
      tagColor: '#6F8EFF',
      expectedType: FeedbackQuestionExpectedType.integer,
      translations: {
        [Locale.fi]: {
          question: 'Kuinka raikkaalta suusi tuntuu?',
          tag: 'Raikkaus',
        },
        [Locale.sv]: {
          question: 'Hur fräsch är din mun?',
          tag: 'Fräschet',
        },
      },
    },
    {
      question: 'How good do you feel in general?',
      questionOrder: 3,
      tag: 'Feeling',
      tagColor: '#9D75E7',
      expectedType: FeedbackQuestionExpectedType.integer,
      translations: {
        [Locale.fi]: {
          question: 'Millainen olosi yleisesti ottaen on?',
          tag: 'Tunne',
        },
        [Locale.sv]: {
          question: 'Hur bra känner du dig generellt?',
          tag: 'Känsla',
        },
      },
    },
    {
      question: 'I have gum bleeding',
      questionOrder: 4,
      tag: 'Gum Bleeding',
      tagColor: '#FF0000',
      expectedType: FeedbackQuestionExpectedType.boolean,
      translations: {
        [Locale.fi]: {
          question: 'Ikenissäni on verenvuotoa.',
          tag: 'Ienverenvuoto',
        },
        [Locale.sv]: {
          question: 'Mitt tandkött blöder',
          tag: 'Tandköttsblödning',
        },
      },
    },
  ];

  await truncateTable('feedback_question');
  for (const { question, questionOrder, tag, tagColor, expectedType, translations } of questions) {
    await prisma.feedbackQuestion.create({
      data: {
        question,
        questionOrder,
        tag,
        tagColor,
        expectedType,
        translation: {
          createMany: {
            data: [
              { question, tag, locale: 'en' },
              ...(translations
                ? Object.entries(translations).map(([key, value]) => ({
                    question: value.question,
                    tag: value.tag,
                    locale: key as Locale,
                  }))
                : []),
            ],
          },
        },
      },
    });
  }

  const schedules = [
    {
      title: 'Daily',
      schedule: '30 19 * * *',
      translations: {
        [Locale.fi]: {
          title: 'Päivittäin',
        },
        [Locale.sv]: {
          title: 'Varje dag',
        },
      },
    },
    {
      title: 'Two times a week',
      schedule: '30 19 * * 1,3',
      translations: {
        [Locale.fi]: {
          title: 'Kahdesti viikossa',
        },
        [Locale.sv]: {
          title: 'Två gånger i veckan',
        },
      },
    },
    {
      title: 'Once a week',
      schedule: '30 19 * * 1',
      translations: {
        [Locale.fi]: {
          title: 'Kerran viikossa',
        },
        [Locale.sv]: {
          title: 'En gång i veckan',
        },
      },
    },
  ];

  await truncateTable('schedule_recommendation');
  for (const { title, schedule, translations } of schedules) {
    await prisma.scheduleRecommendation.create({
      data: {
        title,
        cronExpression: schedule,
        translation: {
          createMany: {
            data: [
              { title, locale: 'en' },
              ...(translations
                ? Object.entries(translations).map(([key, value]) => ({
                    title: value.title,
                    locale: key as Locale,
                  }))
                : []),
            ],
          },
        },
      },
    });
  }
}

main()
  .then(async () => {
    await prisma.$disconnect();
  })
  .catch(async (e) => {
    console.error(e);
    await prisma.$disconnect();
    process.exit(1);
  });
