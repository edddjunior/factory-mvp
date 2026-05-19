#!/bin/bash

# .antigravity/skills/spec-researcher.sh
# Instrução de Pesquisa Dinâmica para o Agente

TOPIC=$1
LANG="Node.js/TypeScript"

if [ -z "$TOPIC" ]; then
    TOPIC="modern clean architecture and best practices"
fi

echo "🔍 INSTRUÇÃO PARA AGENTE: Pesquise no Google/StackOverflow por: '$TOPIC in $LANG (2025/2026 standards)'"
echo "---"
echo "🎯 OBJETIVO: Atualizar .antigravity/specs/best-practices.json com as descobertas."
echo "⚖️ CRITÉRIO: Focar em performance, segurança e baixo acoplamento."
