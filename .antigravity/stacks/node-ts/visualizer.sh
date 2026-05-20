#!/bin/bash

# .antigravity/skills/visualize-arch.sh
# Automated Architectural Visualization

OUTPUT_FILE=".antigravity/docs/ARCHITECTURE.md"

echo "📊 Generating architecture diagram for the implementation in /app..."

cat <<EOF > $OUTPUT_FILE
# 🏗️ Architectural Visualization (Isolated Mode)

## Layer Coupling Diagram (Pure Business Logic)
\`\`\`mermaid
graph TD
    subgraph Implementation_App [/app]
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
    end
    
    subgraph Harness [Root / .antigravity]
        Guardian[Guardian Skill]
        DocGen[DocGen Skill]
    end
    
    Guardian -.-> Implementation_App
    DocGen -.-> Implementation_App
\`\`\`

## Project Health
- **Runtime**: $(node -v)
- **Engine**: TypeScript $(cd app && npx tsc -v)
- **Status**: Everything isolated in /app
EOF

echo "✅ Diagrama gerado em $OUTPUT_FILE"
