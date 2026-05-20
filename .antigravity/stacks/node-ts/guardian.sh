#!/bin/bash

# .antigravity/skills/guardian.sh
# Security and Architecture Integrity Auditor
# Validates the implementation in the /app directory.

set -e

echo "🛡️ Guardian v3.0: Inspecting implementation in /app..."

# 1. Change to application directory
cd app || exit 1

# 2. Linter & Format (Fail-fast)
echo "🔍 Verifying code style..."
if ! npm run lint --silent; then
    echo "⚠️ Linter failed. Attempting auto-fix..."
    npm run lint:fix > /dev/null 2>&1
    npm run format > /dev/null 2>&1
    if ! npm run lint --silent; then
        echo "❌ Critical Linter Error: Please fix it manually."
        exit 1
    fi
fi

# 3. Unit and Functional Tests
echo "🧪 Running test suite..."
if ! npm run test:coverage -- --run --silent; then
    echo "❌ Tests failed or insufficient coverage!"
    exit 1
fi

# 4. Layer Integrity Verification (Agnostic)
echo "🏗️ Verifying architectural boundaries..."
# Domain layer should not import from Application or Infrastructure (Path relative to src/)
DOMAIN_VIOLATIONS=$(grep -rE "from '.*(application|infrastructure).*'" src/domain || true)
if [ ! -z "$DOMAIN_VIOLATIONS" ]; then
    echo "❌ VIOLATION: Domain has external dependencies!"
    echo "$DOMAIN_VIOLATIONS"
    exit 1
fi

APP_VIOLATIONS=$(grep -rE "from '.*infrastructure.*'" src/application || true)
if [ ! -z "$APP_VIOLATIONS" ]; then
    echo "❌ VIOLATION: Application depends on Infrastructure!"
    echo "$APP_VIOLATIONS"
    exit 1
fi

# 5. Security Audit
echo "🛡️ Auditing dependencies..."
if ! npm audit --audit-level=high --silent; then
    echo "⚠️ High-priority vulnerabilities found!"
fi

echo "✅ Validation Successful: The code in /app is compliant."
exit 0
