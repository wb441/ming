#!/bin/sh
if [ "${ENABLE_Z2M:-true}" != "true" ]; then
  echo "z2m is disabled; keeping container idle"
  while :; do sleep 3600; done
fi
exec /usr/local/bin/docker-entrypoint.sh "$@"
