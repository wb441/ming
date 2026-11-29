#!/bin/sh
if [ "${ENABLE_NODERED:-true}" != "true" ]; then
  echo "nodered is disabled"
  exit 0
fi
exec /usr/src/node-red/entrypoint.sh "$@"
