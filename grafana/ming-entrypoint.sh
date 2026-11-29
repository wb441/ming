#!/bin/sh
if [ "${ENABLE_GRAFANA:-true}" != "true" ]; then
  echo "grafana is disabled; keeping container idle"
  while :; do sleep 3600; done
fi
exec /run.sh "$@"
