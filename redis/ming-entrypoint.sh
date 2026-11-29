#!/bin/sh
if [ "${ENABLE_REDIS:-true}" != "true" ]; then
  echo "redis is disabled"
  exit 0
fi
exec /usr/local/bin/docker-entrypoint.sh "$@"
