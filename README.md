# Lab Architecture Boilerplate

Node.js/TypeScript boilerplate focused on Clean Architecture, 12-Factor principles, and Production Readiness.

## 🚀 Key Features

- **Clean Architecture**: Strict separation of Domain, Application, and Infrastructure layers.
- **Fail-Fast Configuration**: Centralized environment validation using Zod.
- **Observability**: Structured JSON logging with Pino and Correlation ID propagation.
- **Graceful Shutdown**: Reliable shutdown mechanism for HTTP and Database connections.
- **Security**: Pre-configured Helmet, CORS, and Rate Limiting.
- **Multi-Stage Docker**: Slim production images using Distroless.
- **Development Tools**: Husky, lint-staged, ESLint, and Prettier.

## 🛠️ Tech Stack

- **Runtime**: Node.js 20 (LTS)
- **Language**: TypeScript 5
- **Framework**: Express
- **Database**: PostgreSQL 15 + Prisma
- **Validation**: Zod
- **Logging**: Pino
- **Testing**: Vitest + Supertest

## 📦 Getting Started

### Prerequisites

- Node.js 20+
- Docker & Docker Compose

### Installation

```bash
npm install
```

### Environment Setup

```bash
cp .env.example .env
# Fill in your variables
```

### Running Locally

```bash
# Start infrastructure (DB)
docker-compose up -d db

# Run development server
npm run dev
```

### Testing

```bash
npm run test
```

### Docker Build

```bash
docker build -t app-api .
```

## 🏗️ Architecture

```text
app/
├── docker-compose.yml
├── Dockerfile
├── eslint.config.js
├── package.json
├── package-lock.json
├── prisma
│   └── schema.prisma
├── src
│   ├── application
│   ├── domain
│   │   └── errors
│   │       └── app-error.ts
│   └── infrastructure
│       ├── config
│       │   └── env.ts
│       ├── observability
│       │   └── logger.ts
│       ├── persistence
│       │   └── database.ts
│       └── web
│           ├── app.ts
│           ├── routes
│           │   └── health-routes.ts
│           └── server.ts
├── tests
│   ├── functional
│   │   ├── config.test.ts
│   │   ├── health.test.ts
│   │   ├── logging.test.ts
│   │   ├── security.test.ts
│   │   ├── shutdown-manual.ts
│   │   └── shutdown.test.ts
│   └── unit
├── tsconfig.json
└── vitest.config.ts

15 directories, 21 files
```

## 🤖 Automation Hub

This project includes an automated development pipeline located in `.antigravity/`.
See [AGENTS.md](file:///home/edddjunior/Documents/PROJECTS/test/lab-architecture/boilerplate/AGENTS.md) for details on the autonomous orchestration.
