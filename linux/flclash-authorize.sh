#!/bin/bash
# FlClash Authorization Script
# Sets setuid root on FlClashCore binary for TUN mode support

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

# Set ownership to root:root
chown root:root "$CORE_PATH"

# Set setuid bit (+sx)
chmod +sx "$CORE_PATH"

# Verify the permissions were set correctly
if stat -c '%U:%G %A' "$CORE_PATH" | grep -q 'root:.*rws'; then
    echo "Authorization successful: setuid root enabled"
    exit 0
else
    echo "Failed to set setuid permissions" >&2
    exit 1
fi
