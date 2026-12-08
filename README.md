# Lumoral

## Node.js

The project follows Node.js 22, with 22.23.4 as the minimum supported version
for the [October 21, 2026 security fixes](https://nodejs.org/en/blog/vulnerability/october-2026-security-releases).
Package engine ranges allow newer 22.x releases without editing the minimum.

Docker uses `node:22-bookworm-slim`. Deployment builds use `--pull` to fetch
the current base image. GitHub Actions uses Node 22 with `check-latest: true`.
These settings pick up newer 22.x releases on each build without patch pin updates.
The `.nvmrc` file selects major version 22 for local development; install the latest
22.x release with your Node version manager and refresh it when updating locally.

Running services still require a rebuild and redeployment to receive Node updates;
these settings do not schedule deployments. Cloud Functions use Google's managed
`nodejs22` runtime; verify their deployed patch version after runtime updates.
A future Node major upgrade is required before Node 22 reaches end of support.

## Overview

<img width="660" alt="Screenshot 2024-02-21 at 17 30 32" src="https://github.com/koite-health/lumoral-app_2/assets/20586775/1035cfe4-14ab-4940-9428-536cdd667114">

[Lumoral Mobile APP](./lumoral_mobile_app/)
- Firebase is used for authentication (log in only), the lumoral api expects a token from firebase.
- Shopify Storefront is used to get products from the stores (Currently only Finland and Sweden).
- The app uses GraphQL to get data from lumoral api and shopify app.
- The app is integrated to Firebase Analytics and Crashlytics. Firebase Analytics events and descriptions can be found here - https://docs.google.com/spreadsheets/d/1nRAEe9D4y2q9l_J8FO6B1AyuN-tYPJMLmrltXFv-ohY/edit#gid=0

[Lumoral API](./lumoral_api/)
- Firebase Admin SDK is used for authentication and user management.
- The treatments and other data are stored in a postgresql instance.
- Pushes to dev or main will trigger github actions with the new changes.

[Lumoral Functions](./lumoral_functions/)
- The schedule function handles the missed treatments, it runs every hour in a google cloud function.

[Lumoral Shopify APP](./lumoral_shopify_app/)
- This is a custom shopify app installed on each store. It handles the subscriptions with shopify.
- If you want to make changes in the URL or test, make sure to take a look to the shopify partners dashboard.
- It uses Redis to store the user and the subscriptions of each user as there are some limitations to fetch subscriptions.
- If you want to update shopify subscription options or products that it is binded to, look [here](./lumoral_mobile_app/README.md#update-shopify-subscriptions)

[Infra](./infra/)
- Terraform is used to manage the infrastructure.
