#!/bin/sh
if [ "${ENABLE_HOMEASSISTANT:-true}" != "true" ]; then
  echo "homeassistant is disabled; keeping container idle"
  while :; do sleep 3600; done
fi
exec /init "$@"
