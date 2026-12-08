import express from 'express';
import shopify from '../shopify.js';
import Stripe from 'stripe';
import Joi from 'joi';
import 'dotenv/config';
import { store_id } from './common.js';
import redis_client from '../lib/redis.js';
import { processSubscriptions } from '../lib/billing-cron.js';
import { fetchAllSubscriptions } from '../lib/subscription-list.js';

const stripe = new Stripe(``);
const accessToken = process.env.ACCESS_TOKEN;
const router = express.Router();
const billingCronShops = (
  process.env.BILLING_CRON_SHOPS || store_id
)
  .split(',')
  .map((shop) => shop.trim())
  .filter(Boolean);

// the app needs to pass the access token to acces the core admin api
const verifyAccessToken = (req, res, next) => {
  const token = req.headers['x-shopify-access-token'];

  if (token && token === accessToken) {
    // token is correct, proceed to the route handler
    next();
  } else {
    res.status(401).send('Unauthorized: Invalid access token');
  }
};

router.get('/health', async (req, res) => {
  console.log('lumoral_shopify_app redis client isReady:', redis_client.isReady);
  if (redis_client.isReady) {
    res.status(200).send({
      status: 'OK',
      redisClientIsReady: redis_client.isReady,
    });
  } else {
    res.status(500).send({
      status: 'Internal Server Error',
      redisClientIsReady: redis_client.isReady,
    });
  }
});

// this route will fetch all the subscriptions in shopify
// and update redis
router.get('/subscriptions', async (req, res) => {
  try {
    const store = req.query.shop || store_id;
    const session = await shopify.config.sessionStorage.loadSession(store);

    if (!session) {
      return res.status(401).send('No session found');
    }

    const client = new shopify.api.clients.Graphql({ session });
    const allSubscriptions = await fetchAllSubscriptions(client);
    let resdisResponse = null;

    // store the subscriptions in redis
    for (const subscription of allSubscriptions) {
      const userId = subscription.customAttributes.find(
        (attr) => attr.key === 'user_id',
      )?.value;
      if (userId) {
        // Store subscription ID in a Redis set associated with the user ID
        resdisResponse = await redis_client.sAdd(
          `user:${userId}:subscriptions`,
          subscription.id,
        );
      }
    }

    // return all the subscriptions
    res
      .status(200)
      .json({ message: 'cache updated', redisResponse: resdisResponse });
  } catch (error) {
    console.error(error);
    res.status(500).send('Error fetching all subscriptions');
  }
});

router.post('/billing/run-cron', verifyAccessToken, async (req, res) => {
  try {
    console.info(
      'Starting billing cron run for shops:',
      billingCronShops,
    );

    // Cloud Scheduler should trigger one HTTP request that processes every
    // configured shop, instead of relying on per-instance in-memory cron.
    const results = [];

    for (const shop of billingCronShops) {
      results.push(await processSubscriptions(shop));
    }

    console.info('Billing cron run completed successfully:', results);

    res.status(200).json({
      processedAt: new Date().toISOString(),
      shops: billingCronShops,
      results,
    });
  } catch (error) {
    console.error('Error processing subscriptions:', error);
    res.status(500).send('Error processing subscriptions');
  }
});

// this route will return all the susbcription ids for a given user in redis
router.get('/subscriptions/:userId', verifyAccessToken, async (req, res) => {
  try {
    const userId = req.params.userId;
    const subscriptionIds = await redis_client.sMembers(
      `user:${userId}:subscriptions`,
    );

    res.status(200).json({
      userId: userId,
      subscriptionIds: subscriptionIds,
    });
  } catch (error) {
    console.error(error);
    res.status(500).send('Error fetching user subscriptions');
  }
});

router.get('/customer/:id', verifyAccessToken, async (req, res) => {
  try {
    // todo: move this to a middleware
    const store = req.query.shop || store_id;
    const session = await shopify.config.sessionStorage.loadSession(store);

    if (!session) {
      return res.status(401).send('No session found');
    }

    const shopifyId = req.params.id;

    const customer = await stripe.customers.search({
      query: `metadata['shopify_id']:'${shopifyId}'`,
    });

    res.status(200).json(customer);
  } catch (error) {
    console.log(error);
    res.status(500).send('Something went wrong');
  }
});

const customerSchema = Joi.object({
  name: Joi.string().required(),
  email: Joi.string().email().required(),
  payment_method: Joi.string().required(),
  shopify_id: Joi.string().required(),
});

router.post('/payment', verifyAccessToken, async (req, res) => {
  try {
    const store = req.query.shop || store_id;
    const session = await shopify.config.sessionStorage.loadSession(store);

    if (!session) {
      return res.status(401).send('No session found');
    }

    const { value, error } = customerSchema.validate(req.body);
    if (error) {
      return res.status(400).send(error.details[0].message);
    }

    const { name, email, payment_method, shopify_id } = value;
    let customer;

    const existingCustomers = await stripe.customers.search({
      query: `metadata['shopify_id']:'${shopify_id}'`,
    });

    if (existingCustomers.data.length > 0) {
      // customer already exists
      customer = existingCustomers.data[0];
    } else {
      // create a new customer
      customer = await stripe.customers.create({
        name,
        email,
        metadata: { shopify_id: `${shopify_id}` },
      });
    }

    // attach the payment to the customer
    await stripe.paymentMethods.attach(payment_method, {
      customer: customer.id,
    });

    // make it the default source
    customer = await stripe.customers.update(customer.id, {
      invoice_settings: {
        default_payment_method: payment_method,
      },
    });

    res.status(200).json({ data: [customer] });
  } catch (error) {
    console.log(error);
    res.status(500).send('Something went wrong');
  }
});

// this route is used by the lumoral app to execute queries not available via the admin api
router.post('/graphql', verifyAccessToken, async (req, res) => {
  try {
    const { query, variables } = req.body;

    if (!query || !variables) {
      return res.status(400).send('Missing GraphQL query or variables');
    }

    const store = req.query.shop || store_id;
    const session = await shopify.config.sessionStorage.loadSession(store);

    if (!session) {
      return res.status(401).send('No session found');
    }

    const client = new shopify.api.clients.Graphql({ session });

    const response = await client.request(query, {
      variables,
    });

    res.status(200).json(response);
  } catch (error) {
    console.error('Shopify GraphQL request failed:', error?.message ?? error);
    if (error?.body) console.dir(error.body, { depth: null });
    if (error?.response?.body)
      console.dir(error.response.body, { depth: null });
    if (error?.response?.errors)
      console.dir(error.response.errors, { depth: null });

    res.status(500).send('Something went wrong');
  }
});

export default router;
