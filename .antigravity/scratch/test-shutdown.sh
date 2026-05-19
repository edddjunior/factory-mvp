#!/bin/bash

# .antigravity/scratch/test-shutdown.sh
# Script para verificar se o servidor fecha corretamente ao receber SIGTERM

echo "🚀 Iniciando servidor para teste de shutdown..."
export DATABASE_URL="postgresql://user:pass@localhost:5432/db"
export JWT_SECRET="super-secret-at-least-32-characters-long"
npm run dev > shutdown-test.log 2>&1 &
SERVER_PID=$!

# Aguarda o servidor subir
sleep 5
echo "📡 Enviando SIGTERM para o processo do servidor..."
pkill -SIGTERM -f "tsx watch src/infrastructure/web/server.ts"

# Aguarda o shutdown
sleep 5

# Verifica os logs
echo "🔍 Analisando logs..."
if grep -q "received. Starting graceful shutdown" shutdown-test.log && grep -q "HTTP server closed" shutdown-test.log && grep -q "Database connection closed" shutdown-test.log; then
    echo "✅ SUCCESS: Graceful shutdown verificado com sucesso!"
    rm shutdown-test.log
    exit 0
else
    echo "❌ FAILURE: O servidor não fechou conforme o esperado."
    cat shutdown-test.log
    rm shutdown-test.log
    exit 1
fi
