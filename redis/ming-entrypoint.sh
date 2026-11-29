#!/bin/sh
if [ "${ENABLE_REDIS:-true}" != "true" ]; then
  echo "redis is disabled; keeping container idle"
  while :; do sleep 3600; done
fi
exec /usr/local/bin/docker-entrypoint.sh "$@"
