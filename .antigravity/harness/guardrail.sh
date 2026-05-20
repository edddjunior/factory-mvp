#!/bin/bash

# .antigravity/skills/guardrail.sh
# Security Guardrail v1.1
# Prevents autonomous agents from touching production environments.

set -e

COMMAND=$1
BRANCH=$(git rev-parse --abbrev-ref HEAD)
PROTECTED_BRANCHES=("master" "main" "production")
FORBIDDEN_KEYWORDS=("prod" "production" "deploy" "publish")

echo "🛡️ Guardrail: Verifying command safety..."

# 1. Branch Protection
for pb in "${PROTECTED_BRANCHES[@]}"; do
    if [[ "$BRANCH" == "$pb" ]]; then
        echo "❌ ACCESS DENIED: Cannot run autonomous commands on protected branch: $BRANCH"
        exit 1
    fi
done

# Automated Documentation Pipeline
# 2. Command Keyword Protection (if it's a delivery command)
if [[ "$COMMAND" == "deliver" || "$COMMAND" == "deploy" ]]; then
    for kw in "${FORBIDDEN_KEYWORDS[@]}"; do
        if [[ "$*" == *"$kw"* ]]; then
            echo "❌ ACCESS DENIED: Command contains forbidden production keywords: $kw"
            exit 1
        fi
    done
fi

# 3. Secret Protection
if [[ -f "app/.env.production" ]]; then
    echo "⚠️ WARNING: app/.env.production detected. Ensuring it is ignored."
    if ! grep -q ".env.production" .gitignore; then
        echo ".env.production" >> .gitignore
        echo "✅ Added .env.production to .gitignore"
    fi
fi

echo "✅ Validation Successful: The code in /app is compliant."
exit 0
