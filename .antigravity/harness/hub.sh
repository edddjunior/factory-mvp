#!/bin/bash

# .antigravity/harness/hub.sh
# Core Automation Hub v2.0 (Language Agnostic)

set -e

# Load Configuration
CONFIG_FILE=".antigravity/harness.json"
if [[ ! -f "$CONFIG_FILE" ]]; then
    echo "❌ Error: .antigravity/harness.json not found."
    exit 1
fi

STACK_NAME=$(jq -r '.stack' "$CONFIG_FILE")
STACK_PATH=".antigravity/stacks/$STACK_NAME"
HARNESS_PATH=".antigravity/harness"

COMMAND=$1
SHIFT_ARGS=${@:2}

# Guardrail Check (Generic)
chmod +x "$HARNESS_PATH/guardrail.sh"
if ! "$HARNESS_PATH/guardrail.sh" "$COMMAND" "$SHIFT_ARGS"; then
    exit 1
fi

case $COMMAND in
    "ingest")
        echo "📥 [Architect] Ingesting requirements..."
        chmod +x "$HARNESS_PATH/researcher.sh"
        "$HARNESS_PATH/researcher.sh" "$SHIFT_ARGS"
        ;;
    "spec-check")
        echo "📖 [Spec-Consultant] Checking implementation against spec kit..."
        echo "AGENT INSTRUCTION: Read .antigravity/specs/best-practices.json and verify the implementation conforms to the rules."
        ;;
    "pre-flight")
        echo "✈️ [Validator] Running ultra-fast edge validation..."
        chmod +x "$HARNESS_PATH/pre-flight.sh"
        "$HARNESS_PATH/pre-flight.sh"
        ;;
    "compress")
        echo "🗜️ [Guardian] Compressing context..."
        chmod +x "$HARNESS_PATH/compressor.sh"
        "$HARNESS_PATH/compressor.sh"
        ;;
    "validate")
        echo "🛡️ [Validator] Running Stack-Specific Guardian..."
        chmod +x "$STACK_PATH/guardian.sh"
        if ! "$STACK_PATH/guardian.sh"; then
            echo "❌ [Validator] Guardian failed. Triggering Self-Healing..."
            echo "{\"error\": \"Guardian validation failed\", \"timestamp\": \"$(date -Iseconds)\"}" > "$HARNESS_PATH/self_healing_report.json"
            echo "🔄 [Self-Healing] Error report generated at $HARNESS_PATH/self_healing_report.json for Coder agent."
            exit 1
        fi
        echo "✅ [Validator] Validation passed."
        ;;
    "stats")
        echo "📊 [Reviewer] Generating Stack-Specific benchmarks..."
        chmod +x "$STACK_PATH/stats.sh"
        "$STACK_PATH/stats.sh"
        ;;
    "docs")
        echo "📝 [Reviewer] Generating Stack-Specific documentation..."
        chmod +x "$STACK_PATH/doc_gen.sh"
        "$STACK_PATH/doc_gen.sh"
        ;;
    "visualize")
        echo "🖼️ [Reviewer] Visualizing Stack-Specific architecture..."
        chmod +x "$STACK_PATH/visualizer.sh"
        "$STACK_PATH/visualizer.sh"
        ;;
    "deliver")
        echo "🚀 [Integrator] Committing and pushing changes..."
        BRANCH_NAME="auto/update-$(date +%s)"
        git checkout -b "$BRANCH_NAME"
        git add .
        git commit -m "feat(pipeline): automated cycle completion [$STACK_NAME]"
        echo "✅ [Integrator] Committed to branch $BRANCH_NAME. Ready for PR."
        ;;
    *)
        echo "Usage: $0 {ingest|spec-check|pre-flight|compress|validate|stats|docs|visualize|deliver}"
        exit 1
        ;;
esac
