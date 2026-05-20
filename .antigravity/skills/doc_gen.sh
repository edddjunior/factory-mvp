#!/bin/bash

# .antigravity/skills/doc_gen.sh
# Gerador de Documentação Automática

echo "📝 Atualizando a documentação técnica..."

# 1. Gerar Árvore do Projeto
echo "🌳 Mapeando estrutura do projeto..."
tree -I 'node_modules|dist|.git' > .antigravity/docs/project-structure.txt

# 3. Listar Entidades e Casos de Uso
echo "🧱 Listando entidades de domínio..."
ls app/domain/entities > .antigravity/docs/domain-entities.txt 2>/dev/null || echo "Nenhuma entidade ainda." > .antigravity/docs/domain-entities.txt

echo "⚙️ Listando casos de uso da aplicação..."
ls app/application > .antigravity/docs/use-cases.txt 2>/dev/null || echo "Nenhum caso de uso ainda." > .antigravity/docs/use-cases.txt

# 4. Atualizar o Manifesto Principal (Exemplo simples)
echo "✅ Documentação atualizada em .antigravity/docs/"
