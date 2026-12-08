#!/bin/sh

set -e

npm run prisma db push
docker compose up -d --build api
