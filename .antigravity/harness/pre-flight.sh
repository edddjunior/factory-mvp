#!/bin/bash
# Generic pre-flight wrapper
STACK=$(grep -o '"stack": "[^"]*' .antigravity/harness.json | cut -d'"' -f4)
if [ -z "$STACK" ]; then
    STACK="node-ts"
fi
TARGET=".antigravity/stacks/$STACK/pre-flight.sh"
if [ -f "$TARGET" ]; then
    exec bash "$TARGET" "$@"
else
    echo "{\"status\": \"failed\", \"step\": \"system\", \"error\": \"Missing stack specific pre-flight\"}"
    exit 1
fi
