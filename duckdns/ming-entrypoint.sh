#!/bin/sh
if [ "${ENABLE_DUCKDNS:-true}" != "true" ]; then
  echo "duckdns is disabled; keeping container idle"
  while :; do sleep 3600; done
fi
exec /init "$@"
