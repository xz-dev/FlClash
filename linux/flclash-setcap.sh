#!/bin/bash
# FlClash Capabilities Setup Script
# This script is called by pkexec to set required capabilities

set -e

if [ $# -lt 1 ]; then
    echo "Usage: $0 <core_binary_path>" >&2
    exit 1
fi

CORE_PATH="$1"

if [ ! -f "$CORE_PATH" ]; then
    echo "Error: Core binary not found at $CORE_PATH" >&2
    exit 1
fi

# Set CAP_NET_ADMIN capability (allows managing network interfaces and creating TUN devices)
# +eip = Effective, Inheritable, Permitted
setcap cap_net_admin+eip "$CORE_PATH"

# Verify the capability was set successfully
if getcap "$CORE_PATH" | grep -q "cap_net_admin+eip"; then
    echo "Capabilities set successfully"
    exit 0
else
    echo "Failed to set capabilities" >&2
    exit 1
fi
