#!/bin/bash

# .antigravity/setup-factory.sh
# Guia de configuração da Fábrica de Software

echo "🏭 Iniciando Configuração da Fábrica GitHub Native..."

# 1. Verificar GitHub CLI
if ! command -v gh &> /dev/null; then
    echo "❌ Erro: GitHub CLI (gh) não encontrado. Instale-o ou configure manualmente."
    exit 1
fi

# 2. Obter Token (ou instruir)
echo "🔑 Você precisará de um Personal Access Token (PAT) com permissões 'repo' e 'workflow'."
echo "Dica: Você pode gerar um rápido com: gh auth token"
echo "---------------------------------------------------"

# 3. Mostrar template de configuração
echo "📝 Adicione o seguinte ao seu arquivo ~/.gemini/antigravity-cli/mcp_config.json:"
echo ""
cat <<EOF
{
  "mcpServers": {
    "github": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"],
      "env": {
        "GITHUB_PERSONAL_ACCESS_TOKEN": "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"
      }
    }
  }
}
EOF

echo ""
echo "---------------------------------------------------"
echo "✅ Após salvar, reinicie o Antigravity e diga: 'Antigravity, verifique conexão mcp:github'"
