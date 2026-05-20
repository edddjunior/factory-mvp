#!/bin/bash

# .antigravity/skills/visualize-arch.sh
# Silicon Valley Standard: Automated Architectural Diagrams

OUTPUT_FILE=".antigravity/docs/ARCHITECTURE.md"

echo "📊 Gerando diagrama de arquitetura (Mermaid)..."

cat <<EOF > $OUTPUT_FILE
# 🏗️ Architectural Visualization

## Layer Coupling Diagram
\`\`\`mermaid
graph TD
    subgraph Infrastructure
        Web[Web/Express]
        Persistence[Prisma/DB]
        Config[Env/Config]
    end

    subgraph Application
        UC[Use Cases]
    end

    subgraph Domain
        Entities[Entities]
        Errors[AppError]
    end

    Web --> UC
    Persistence --> Entities
    UC --> Domain
    Infrastructure --> Application
    Application --> Domain
\`\`\`

## Project Health
- **Runtime**: $(node -v)
- **Engine**: TypeScript $(npx tsc -v)
- **Observability**: Pino + Correlation ID
- **Security**: Helmet + RateLimit + Zod
EOF

echo "✅ Diagrama gerado em $OUTPUT_FILE"
