#!/bin/sh
if [ "${ENABLE_ROCONMQTT:-true}" != "true" ]; then
  echo "roconmqtt is disabled"
  exit 0
fi
exec /app/RoconMqtt "$@"
