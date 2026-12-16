#!/bin/sh
set -eu

if [ "${RUN_MIGRATIONS:-true}" = "true" ]; then
  if [ -f "packages/backend/package.json" ]; then
    node packages/backend/node_modules/prisma/build/index.js migrate deploy --schema packages/backend/prisma/schema.prisma
  else
    node node_modules/prisma/build/index.js migrate deploy --schema prisma/schema.prisma
  fi
fi

if [ -f "packages/backend/dist/main.js" ]; then
  exec node packages/backend/dist/main.js
fi

exec node dist/main.js
