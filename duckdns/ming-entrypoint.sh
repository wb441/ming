#!/bin/sh
if [ "${ENABLE_DUCKDNS:-true}" != "true" ]; then
  echo "duckdns is disabled"
  exit 0
fi
exec /init "$@"
