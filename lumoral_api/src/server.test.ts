import { request, setup } from './utils/setup';

beforeAll(async () => {
  await setup();
});

const subject = async (data: Record<string, unknown>) =>
  await request
    .post('/graphql')
    .send(data)
    .set('Content-Type', 'application/json');

// @TODO update
describe('server', () => {
  it('should work', async () => {
    expect(true).toBe(true);
  });
});
