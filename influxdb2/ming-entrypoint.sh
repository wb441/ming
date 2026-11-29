#!/bin/sh
if [ "${ENABLE_INFLUXDB:-true}" != "true" ]; then
  echo "influxdb is disabled"
  exit 0
fi
exec /entrypoint.sh "$@"
