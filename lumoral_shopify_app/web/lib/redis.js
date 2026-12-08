import { createClient } from 'redis';
import 'dotenv/config';

const redis = createClient({ url: process.env.REDIS }).on('error', (err) => {
  console.log('Redis Client Error', err);
});

await redis.connect();

export default redis;
