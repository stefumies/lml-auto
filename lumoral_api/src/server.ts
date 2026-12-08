import path from 'path';
import express from 'express';
import bodyParser from 'body-parser';
import cors from 'cors';
import helmet from 'helmet';
import http from 'http';
import { applyMiddleware } from 'graphql-middleware';
import { ApolloServer } from '@apollo/server';
import { expressMiddleware } from '@as-integrations/express5';
import { ApolloServerPluginDrainHttpServer } from '@apollo/server/plugin/drainHttpServer';
import { loadFilesSync } from '@graphql-tools/load-files';
import { mergeResolvers } from '@graphql-tools/merge';
import { makeExecutableSchema } from '@graphql-tools/schema';
import prisma from './db/prisma.js';

import { Context, getContext } from './graphql/context.js';
import resolvers from './graphql/resolvers/index.js';
import permissions from './graphql/permissions.js';
import logger from './logger.js';
import { formatError } from './utils/error.js';
import { fileURLToPath } from 'url';

const currentFilePath = fileURLToPath(import.meta.url);
const currentDirPath = path.dirname(currentFilePath);

const typesArray = loadFilesSync(path.join(currentDirPath, './graphql/types'));
const mergedResolvers = mergeResolvers(resolvers);
const schema = makeExecutableSchema({
  typeDefs: typesArray,
  resolvers: mergedResolvers,
});

const app = express();
const httpServer = http.createServer(app);

const server = new ApolloServer<Context>({
  schema: applyMiddleware(schema, permissions),
  plugins: [ApolloServerPluginDrainHttpServer({ httpServer })],
  logger,
  formatError,
});

type QueryResult = Array<{ now: Date }>;

const healthCheck = async (req: express.Request, res: express.Response): Promise<void> => {
  try {
    const result: QueryResult = await prisma.$queryRaw`SELECT NOW()`;
    logger.info(`lumoral_api healthCheck result: ${result[0].now.toISOString()}`);
    res.status(200).send({
      status: 'OK',
      databaseStatus: 'online',
    });
  } catch (error: unknown) {
    const status = 'Internal Server Error';
    const databaseStatus = 'offline';
    if (error instanceof Error) {
      res.status(500).send({
        status,
        databaseStatus,
        error: error.message,
      });
    } else {
      res.status(500).send({
        status,
        databaseStatus,
        error: 'An unknown error occurred',
      });
    }
  }
};

async function getHttpServer() {
  const httpServer = http.createServer(app);
  await server.start();

  app.use(
    cors(),
    helmet({
      crossOriginEmbedderPolicy: false,
      contentSecurityPolicy: {
        directives: {
          imgSrc: [`'self'`, 'data:', 'apollo-server-landing-page.cdn.apollographql.com'],
          scriptSrc: [`'self'`, `https: 'unsafe-inline'`],
          manifestSrc: [`'self'`, 'apollo-server-landing-page.cdn.apollographql.com'],
          frameSrc: [`'self'`, 'sandbox.embed.apollographql.com'],
        },
      },
    }),
    bodyParser.json(),
    bodyParser.urlencoded({ extended: true })
  );

  app.use(
    '/graphql',
    expressMiddleware(server, {
      context: async ({ req }) => {
        return await getContext({ req });
      },
    })
  );

  app.use('/api/health', healthCheck);

  return httpServer;
}

export default getHttpServer;
