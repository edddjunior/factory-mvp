#!/bin/bash

# .antigravity/skills/doc_gen.sh
# Automated Documentation Pipeline

echo "📝 Updating technical documentation for the application in /app..."

# 1. Create docs directory if it doesn't exist
mkdir -p .antigravity/docs/

# 2. Map folder structure
echo "🌳 Mapping implementation structure..."
tree -I 'node_modules|dist|.git' app/ > .antigravity/docs/project-structure.txt

# 3. List Entities and Use Cases (Inside app/src)
echo "🧱 Listing domain entities..."
ls app/src/domain/entities > .antigravity/docs/domain-entities.txt 2>/dev/null || echo "No entities yet." > .antigravity/docs/domain-entities.txt

echo "⚙️ Listing application use cases..."
ls app/src/application > .antigravity/docs/use-cases.txt 2>/dev/null || echo "No use cases yet." > .antigravity/docs/use-cases.txt

echo "🔄 Updating README.md architecture section..."
awk -v r="$(cat .antigravity/docs/project-structure.txt)" '
  /^## 🏗️ Architecture/ {
    print
    print ""
    print "```text"
    print r
    print "```"
    print ""
    p = 1
    next
  }
  /^## / && p { p = 0 }
  !p { print }
' README.md > README.tmp && mv README.tmp README.md

echo "✅ Documentation updated in .antigravity/docs/ and README.md"
