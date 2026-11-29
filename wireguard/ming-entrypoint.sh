#!/bin/sh
if [ "${ENABLE_WIREGUARD:-true}" != "true" ]; then
  echo "wireguard is disabled; keeping container idle"
  while :; do sleep 3600; done
fi
exec /init "$@"
