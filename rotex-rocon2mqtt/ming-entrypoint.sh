#!/bin/sh
if [ "${ENABLE_ROCONMQTT:-true}" != "true" ]; then
  echo "roconmqtt is disabled; keeping container idle"
  while :; do sleep 3600; done
fi
exec /app/RoconMqtt "$@"
