#!/bin/sh
if [ "${ENABLE_Z2M:-true}" != "true" ]; then
  echo "z2m is disabled"
  exit 0
fi
exec /usr/local/bin/docker-entrypoint.sh "$@"
