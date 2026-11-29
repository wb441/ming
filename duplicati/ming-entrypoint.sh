#!/bin/sh
if [ "${ENABLE_DUPLICATI:-true}" != "true" ]; then
  echo "duplicati is disabled"
  exit 0
fi
exec /init "$@"
