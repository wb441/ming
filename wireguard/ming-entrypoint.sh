#!/bin/sh
if [ "${ENABLE_WIREGUARD:-true}" != "true" ]; then
  echo "wireguard is disabled"
  exit 0
fi
exec /init "$@"
