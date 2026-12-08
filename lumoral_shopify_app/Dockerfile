FROM node:22-bookworm-slim as base
RUN apt-get update && apt-get install -y openssl
RUN mkdir -p /app && chown -R node:node /app

# ARG SHOPIFY_API_KEY
# ENV SHOPIFY_API_KEY=$SHOPIFY_API_KEY
# EXPOSE 8081
# WORKDIR /app
# COPY web .
# RUN npm install
# RUN cd frontend && npm install && npm run build
# CMD ["npm", "run", "serve"]

WORKDIR /app

USER node

ENV NODE_ENV production

COPY --chown=node web .
COPY --chown=node scripts/build-and-serve.sh ./build-and-serve.sh
RUN chmod +x ./build-and-serve.sh
RUN cd ./frontend && npm ci
RUN cd . && npm ci --only-production

CMD ["sh", "./build-and-serve.sh"]
