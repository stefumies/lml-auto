#!/bin/sh

set -e

cd /app/frontend
npm run build
cd /app
node index.js
