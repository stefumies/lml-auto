// @ts-check
import { join } from 'path';
import { readFileSync } from 'fs';
import 'dotenv/config';
import express from 'express';
import serveStatic from 'serve-static';

import shopify from './shopify.js';
import WebhookHandlers from './webhooks.js';

import apiRoutes from './routes/api.js';
import appRoutes from './routes/app.js';

const PORT = parseInt(
  process.env.BACKEND_PORT || process.env.PORT || '3000',
  10,
);

const STATIC_PATH =
  process.env.NODE_ENV === 'production'
    ? `${process.cwd()}/frontend/dist`
    : `${process.cwd()}/frontend/`;

const app = express();

// Set up Shopify authentication and webhook handling
app.get(shopify.config.auth.path, shopify.auth.begin());
app.get(
  shopify.config.auth.callbackPath,
  shopify.auth.callback(),
  shopify.redirectToShopifyOrAppRoot(),
);
app.post(
  shopify.config.webhooks.path,
  shopify.processWebhooks({ webhookHandlers: WebhookHandlers }),
);

// If you are adding routes outside of the /api path, remember to
// also add a proxy rule for them in web/frontend/vite.config.js
app.use(express.json());

// api route will be used by the admin panel; rest endpoints
app.use(/^\/api\/.*/, shopify.validateAuthenticatedSession());
app.use('/api', apiRoutes);

// app route will be used by the flutter app
// todo: add authentication
app.use('/app', appRoutes);

app.use(shopify.cspHeaders());
app.use(serveStatic(STATIC_PATH, { index: false }));

app.use(/.*/, shopify.ensureInstalledOnShop(), async (_req, res, _next) => {
  return res
    .status(200)
    .set('Content-Type', 'text/html')
    .send(readFileSync(join(STATIC_PATH, 'index.html')));
});

app.listen(PORT);
