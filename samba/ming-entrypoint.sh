#!/bin/sh
if [ "${ENABLE_SAMBA:-true}" != "true" ]; then
  echo "samba is disabled; keeping container idle"
  while :; do sleep 3600; done
fi
exec /sbin/tini -- /usr/bin/samba.sh "$@"
