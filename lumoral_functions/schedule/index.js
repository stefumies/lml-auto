const functions = require('@google-cloud/functions-framework');
const Pool = require('pg-pool');
const winston = require('winston');
const { LoggingWinston } = require('@google-cloud/logging-winston');
require('dotenv').config();

const pool = new Pool({
  connectionString: process.env.DATABASE_URL,
});

const loggingWinston = new LoggingWinston();

const logger = winston.createLogger({
  level: 'info',
  format: winston.format.combine(
    winston.format.uncolorize(),
    winston.format.splat(),
    winston.format.timestamp()
  ),
  transports: [
    new winston.transports.Console(),
    // Add Cloud Logging
    loggingWinston,
  ],
});

async function handleMissedTreatments() {
  const client = await pool.connect();
  const result = await client.query(
    `
      set timezone to 'UTC';
      insert into treatment (customer_id, date, updated_at)
      select 
        c.id as customer_id,
        s.schedule_date as date,
        now() as updated_at
      from customer c 
      inner join lateral get_schedule(
        c.id,
        c.time_zone,
        (now() - interval '1 week')::timestamp,
        (now() + interval '2 weeks')::timestamp) as s on s.id = c.id
      where s.treatment_id is null
      and s.schedule_date at time zone 'UTC' at time zone c.time_zone < now() at time zone c.time_zone
      on conflict (customer_id, date) do nothing;
    `
  );
  logger.info(`Updated ${result.rowCount ?? 0} customers`);
}

functions.http('schedule', async (_req, res) => {
  try {
    await handleMissedTreatments();
    res.status(204).send('');
  } catch (error) {
    logger.error(error);
    res
      .status(500)
      .send('message' in error ? error.message : 'Something went wrong.');
  }
});
