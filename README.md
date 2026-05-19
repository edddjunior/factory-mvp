# Boilerplate 2.0.0 Elite Industrial

Enterprise-grade Node.js/TypeScript boilerplate focused on Clean Architecture, 12-Factor principles, and Production Readiness.

## 🚀 Key Features

- **Clean Architecture**: Strict separation of Domain, Application, and Infrastructure layers.
- **Fail-Fast Configuration**: Centralized environment validation using Zod.
- **Production Observability**: Structured JSON logging with Pino and Correlation ID propagation.
- **Graceful Shutdown**: Reliable shutdown engine for HTTP and Database connections.
- **Security First**: Pre-configured Helmet, CORS, and Rate Limiting.
- **Multi-Stage Docker**: Ultra-slim production images using Distroless.
- **Development Experience**: Husky, lint-staged, ESLint (Flat Config), and Prettier.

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

### Docker Production Build

```bash
docker build -t elite-api .
```

## 🏗️ Architecture

```text
src/
├── domain/         # Business Logic (Entities, Value Objects)
├── application/    # Orchestration (Use Cases)
└── infrastructure/ # Implementation (Web, DB, External APIs)
```

## 📜 Constitution

This project follows the **Lab Architecture Constitution**. See `.specify/memory/constitution.md` for details.
