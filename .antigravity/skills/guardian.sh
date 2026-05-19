#!/bin/bash

# .antigravity/skills/guardian.sh
# O Guardião da Fábrica: Validação Total e Auto-Correção

echo "🛡️ O Guardião está verificando a integridade da fábrica..."

# 1. Validação de Linter
echo "🔍 Verificando Code Style (ESLint)..."
npm run lint --silent
if [ $? -ne 0 ]; then
    echo "❌ Erro de Linter detectado! Iniciando auto-fix..."
    npm run lint:fix
    npm run format
fi

# 2. Execução de Testes com Cobertura
echo "🧪 Rodando Suite de Testes (Vitest)..."
TEST_OUTPUT=$(npm run test:coverage -- --run --silent 2>&1)
if [ $? -ne 0 ]; then
    echo "{\"status\": \"failed\", \"step\": \"tests\", \"payload\": \"$(echo $TEST_OUTPUT | tail -n 20 | sed 's/"/\\"/g')\"}"
    exit 1
fi

# 3. Verificação de Padrões Arquiteturais (Opcional: grep por importações proibidas)
echo "🏗️ Verificando restrições de camadas..."
# Exemplo: Domain não pode importar Infrastructure
IF_IMPORTS=$(grep -r "from '.*infrastructure.*'" src/domain)
if [ ! -z "$IF_IMPORTS" ]; then
    echo "❌ VIOLAÇÃO DE ARQUITETURA: Domínio importando Infraestrutura!"
    echo "$IF_IMPORTS"
    exit 1
fi

echo "✅ A fábrica está maravilhosa! Tudo verificado."
exit 0
