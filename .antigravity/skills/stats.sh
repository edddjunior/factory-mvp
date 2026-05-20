#!/bin/bash
# Generic pipeline wrapper
SCRIPT_NAME=$(basename "$0")
STACK=$(grep -o '"stack": "[^"]*' .antigravity/harness.json | cut -d'"' -f4)
if [ -z "$STACK" ]; then
    STACK="node-ts"
fi

TARGET=".antigravity/stacks/$STACK/$SCRIPT_NAME"

if [ -f "$TARGET" ]; then
    exec bash "$TARGET" "$@"
else
    echo "❌ Target script not found for stack '$STACK': $TARGET"
    exit 1
fi
