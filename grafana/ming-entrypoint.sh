#!/bin/sh
if [ "${ENABLE_GRAFANA:-true}" != "true" ]; then
  echo "grafana is disabled"
  exit 0
fi
exec /run.sh "$@"
