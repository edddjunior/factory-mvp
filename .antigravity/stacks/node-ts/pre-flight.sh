#!/bin/bash

# .antigravity/hooks/pre-flight.sh
# Ultra-fast edge validation (Zero Token Cost)

echo "{\"status\": \"running\", \"step\": \"linter\"}"

cd app || exit 1

# 1. Run Linter
LINT_OUTPUT=$(npm run lint --silent 2>&1)
if [ $? -ne 0 ]; then
    echo "{\"status\": \"failed\", \"step\": \"linter\", \"error\": \"$(echo $LINT_OUTPUT | sed 's/"/\\"/g')\"}"
    exit 1
fi

echo "{\"status\": \"running\", \"step\": \"tests\"}"

# 2. Run Tests (Unit)
TEST_OUTPUT=$(npm run test -- --run --silent 2>&1)
if [ $? -ne 0 ]; then
    echo "{\"status\": \"failed\", \"step\": \"tests\", \"error\": \"$(echo $TEST_OUTPUT | sed 's/"/\\"/g')\"}"
    exit 1
fi

echo "{\"status\": \"success\"}"
exit 0
