import supertest from 'supertest';
import getHttpServer from '../server';

let request: supertest.SuperTest<supertest.Test>;

async function setup(): Promise<void> {
  const server = await getHttpServer();
  request = supertest(server);
}

export { request, setup };
