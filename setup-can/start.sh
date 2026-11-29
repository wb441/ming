#!/bin/sh

if [ "${ENABLE_SETUP_CAN:-true}" != "true" ]; then
  echo "setup-can is disabled"
  exit 0
fi

apk add --no-cache iproute2 can-utils
echo "Setting up CAN interface..."

if ! ip link show can0 > /dev/null 2>&1; then
  echo "WARNING: can0 interface not found. Ensure the MCP2515 device tree overlay is loaded via Balena config."
  echo "Set BALENA_HOST_CONFIG_dtoverlay=mcp2515-can0,oscillator=16000000,interrupt=25"
  exit 0
fi

if ip -d link show can0 | grep -q "bitrate 20000"; then
  echo "CAN interface can0 already configured with bitrate 20000"
  ip link set can0 up 2>/dev/null || true
  echo "CAN interface can0 is up"
  exit 0
fi

ip link set dev can0 down 2>/dev/null || true
sleep 1
ip link set dev can0 type can bitrate 20000
ip link set dev can0 up
echo "CAN interface can0 is up with bitrate 20000"
