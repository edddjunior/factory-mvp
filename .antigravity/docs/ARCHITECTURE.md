# 🏗️ Architectural Visualization

## Layer Coupling Diagram
```mermaid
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
```

## Project Health
- **Runtime**: v24.11.1
- **Engine**: TypeScript Version 6.0.3
- **Observability**: Pino + Correlation ID
- **Security**: Helmet + RateLimit + Zod
