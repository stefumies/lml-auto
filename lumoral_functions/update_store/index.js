const functions = require('@google-cloud/functions-framework');
const winston = require('winston');
const { LoggingWinston } = require('@google-cloud/logging-winston');
require('dotenv').config();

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

functions.http('update_store', async (_req, res) => {
  try {
    const requests = [
      fetch('https://shopify-app-57pyis53ga-ew.a.run.app/app/subscriptions?shop=offline_lumoral-fi.myshopify.com'),
      fetch('https://shopify-app-57pyis53ga-ew.a.run.app/app/subscriptions?shop=offline_lumoral-se.myshopify.com')
    ];

    await Promise.all(requests);    
    res.status(200).send('Shops updated');
  } catch(error) {
    logger.error(error)
    res
      .status(500)
      .send('message' in error ? error.message : 'Something went wrong.')

  }
})
