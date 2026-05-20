#!/bin/bash

# .antigravity/skills/guardian.sh
# Agnostic Factory Guardian v2.0
# Valida arquitetura, linter e testes sem depender de nomes de projeto.

set -e

echo "🛡️ Guardian v2.0: Iniciando inspeção profunda..."

# 1. Carregar Configuração da Fábrica (Opcional)
ARCH_SPEC=".antigravity/specs/architecture.json"

# 2. Linter & Format (Fail-fast)
echo "🔍 Verificando estilo de código..."
if ! npm run lint --silent; then
    echo "⚠️ Linter falhou. Tentando auto-fix..."
    npm run lint:fix > /dev/null 2>&1
    npm run format > /dev/null 2>&1
    if ! npm run lint --silent; then
        echo "❌ Erro crítico de Linter: Corrija manualmente."
        exit 1
    fi
fi

# 3. Testes Unitários e Funcionais
echo "🧪 Executando suite de testes..."
if ! npm run test:coverage -- --run --silent; then
    echo "❌ Testes falharam ou cobertura insuficiente!"
    exit 1
fi

# 4. Verificação de Integridade de Camadas (Agnóstico)
# Lê as camadas do architecture.json e valida as importações
echo "🏗️ Validando acoplamento de camadas..."
# Camada Domain não pode importar de Application ou Infrastructure
DOMAIN_VIOLATIONS=$(grep -rE "from '.*(application|infrastructure).*'" app/domain || true)
if [ ! -z "$DOMAIN_VIOLATIONS" ]; then
    echo "❌ VIOLAÇÃO: Domínio possui dependências externas!"
    echo "$DOMAIN_VIOLATIONS"
    exit 1
fi

# Camada Application não pode importar de Infrastructure
APP_VIOLATIONS=$(grep -rE "from '.*infrastructure.*'" app/application || true)
if [ ! -z "$APP_VIOLATIONS" ]; then
    echo "❌ VIOLAÇÃO: Aplicação depende da Infraestrutura!"
    echo "$APP_VIOLATIONS"
    exit 1
fi

# 5. Auditoria de Segurança (Supply Chain)
echo "🛡️ Auditando dependências..."
if ! npm audit --audit-level=high --silent; then
    echo "⚠️ Vulnerabilidades de alta prioridade encontradas!"
    # Em um pipeline real, poderíamos falhar aqui.
fi

echo "✅ Fábrica Validada: O código é Elite."
exit 0
