#!/bin/sh
if [ "${ENABLE_SAMBA:-true}" != "true" ]; then
  echo "samba is disabled"
  exit 0
fi
exec /sbin/tini -- /usr/bin/samba.sh "$@"
