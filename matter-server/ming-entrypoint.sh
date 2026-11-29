#!/bin/sh
if [ "${ENABLE_MATTER_SERVER:-true}" != "true" ]; then
  echo "matter-server is disabled"
  exit 0
fi
exec matter-server "$@"
