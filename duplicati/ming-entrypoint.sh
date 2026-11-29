#!/bin/sh
if [ "${ENABLE_DUPLICATI:-true}" != "true" ]; then
  echo "duplicati is disabled; keeping container idle"
  while :; do sleep 3600; done
fi
exec /init "$@"
