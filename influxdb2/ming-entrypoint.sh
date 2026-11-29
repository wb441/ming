#!/bin/sh
if [ "${ENABLE_INFLUXDB:-true}" != "true" ]; then
  echo "influxdb is disabled; keeping container idle"
  while :; do sleep 3600; done
fi
exec /entrypoint.sh "$@"
