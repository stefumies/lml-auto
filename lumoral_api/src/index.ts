import config from './config.js';
import logger from './logger.js';
import getHttpServer from './server.js';

async function main() {
  const httpServer = await getHttpServer();
  await new Promise<void>((resolve) =>
    httpServer.listen({ port: config.port }, resolve)
  );
  logger.info(`🚀 Server ready at http://localhost:${config.port}`);
}

main();
