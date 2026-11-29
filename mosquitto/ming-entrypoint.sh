#!/bin/sh
if [ "${ENABLE_MOSQUITTO:-true}" != "true" ]; then
  echo "mosquitto is disabled"
  exit 0
fi
exec /docker-entrypoint.sh "$@"
