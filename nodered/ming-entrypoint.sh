#!/bin/sh
if [ "${ENABLE_NODERED:-true}" != "true" ]; then
  echo "nodered is disabled; keeping container idle"
  while :; do sleep 3600; done
fi
exec /usr/src/node-red/entrypoint.sh "$@"
