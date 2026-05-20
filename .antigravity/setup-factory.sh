#!/bin/bash

# .antigravity/setup-factory.sh
# Software Factory Setup Guide

echo "🏭 Starting GitHub Native Factory Setup..."

# 1. Verificar GitHub CLI
if ! command -v gh &> /dev/null; then
    echo "❌ Error: GitHub CLI (gh) not found. Install it or configure manually."
    exit 1
fi

# 2. Obter Token (ou instruir)
echo "🔑 You will need a Personal Access Token (PAT) with 'repo' and 'workflow' permissions."
echo "Tip: You can quickly generate one with: gh auth token"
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
echo "✅ After saving, restart Antigravity and say: 'Antigravity, verify mcp:github connection'"
