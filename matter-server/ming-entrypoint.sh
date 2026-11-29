#!/bin/sh
if [ "${ENABLE_MATTER_SERVER:-true}" != "true" ]; then
  echo "matter-server is disabled; keeping container idle"
  while :; do sleep 3600; done
fi
exec matter-server "$@"
