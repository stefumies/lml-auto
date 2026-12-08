import winston from 'winston';
import { LoggingWinston } from '@google-cloud/logging-winston';
import config from './config.js';

const logger = winston.createLogger({
  transports: [
    new winston.transports.Console({
      level: config.isProd ? 'info' : 'debug',
      format: winston.format.combine(
        config.isProd ? winston.format.uncolorize() : winston.format.colorize(),
        winston.format.splat(),
        winston.format.timestamp()
      ),
    }),
    ...(config.isProd ? [new LoggingWinston()] : []),
  ],
});

export default logger;
