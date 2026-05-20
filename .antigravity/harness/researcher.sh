#!/bin/bash

# .antigravity/skills/spec-researcher.sh
# Dynamic Research Instruction for the Agent

TOPIC=$1
LANG="Node.js/TypeScript"

if [ -z "$TOPIC" ]; then
    TOPIC="modern clean architecture and best practices"
fi

echo "🔍 AGENT INSTRUCTION: Search Google/StackOverflow for: '$TOPIC in $LANG (recent standards)'"
echo "---"
echo "🎯 OBJECTIVE: Update .antigravity/specs/best-practices.json with the findings."
echo "⚖️ CRITERIA: Focus on performance, security, and low coupling."
