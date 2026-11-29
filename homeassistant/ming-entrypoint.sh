#!/bin/sh
if [ "${ENABLE_HOMEASSISTANT:-true}" != "true" ]; then
  echo "homeassistant is disabled"
  exit 0
fi
exec /init "$@"
