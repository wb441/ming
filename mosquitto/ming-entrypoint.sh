#!/bin/sh
if [ "${ENABLE_MOSQUITTO:-true}" != "true" ]; then
  echo "mosquitto is disabled; keeping container idle"
  while :; do sleep 3600; done
fi
exec /docker-entrypoint.sh "$@"
