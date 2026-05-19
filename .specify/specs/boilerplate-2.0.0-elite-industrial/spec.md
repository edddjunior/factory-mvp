# Feature Specification: Boilerplate 2.0.0 Elite Industrial

**Feature Branch**: `feat/boilerplate-2.0.0-elite-industrial`

**Created**: 2026-05-19

**Status**: Draft

**Input**: User description: "Gere a especificação técnica exaustiva para o esqueleto do nosso boilerplate 2.0.0 de Elite Industrial..."

## 1. Technical Context & Multi-Stage Infrastructure

### Dockerfile (Multi-Stage)
```dockerfile
# Stage 1: Dependencies
FROM node:20-alpine AS deps
RUN apk add --no-cache libc6-compat
WORKDIR /app
COPY package*.json ./
RUN npm ci

# Stage 2: Builder
FROM node:20-alpine AS builder
WORKDIR /app
COPY --from=deps /app/node_modules ./node_modules
COPY . .
RUN npm run build

# Stage 3: Runner
FROM gcr.io/distroless/nodejs20-debian12 AS runner
WORKDIR /app
ENV NODE_ENV production
COPY --from=builder /app/dist ./dist
COPY --from=builder /app/node_modules ./node_modules
COPY package.json ./

USER nonroot
EXPOSE 3000
CMD ["dist/infrastructure/web/server.js"]
```

### docker-compose.yml
```yaml
version: '3.8'
services:
  app:
    build:
      context: .
      target: deps
    volumes:
      - .:/app
      - /app/node_modules
    ports:
      - "3000:3000"
    environment:
      - NODE_ENV=development
      - DATABASE_URL=postgresql://user:pass@db:5432/db
    depends_on:
      db:
        condition: service_healthy
    command: npm run dev

  db:
    image: postgres:15-alpine
    environment:
      - POSTGRES_USER=user
      - POSTGRES_PASSWORD=pass
      - POSTGRES_DB=db
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U user -d db"]
      interval: 5s
      timeout: 5s
      retries: 5
```

## 2. Fail-Fast Environment (Zod)

**File**: `src/infrastructure/config/env.ts`

```typescript
import { z } from 'zod';

const envSchema = z.object({
  PORT: z.coerce.number().default(3000),
  NODE_ENV: z.enum(['development', 'production', 'test']).default('development'),
  DATABASE_URL: z.string().url(),
  JWT_SECRET: z.string().min(32),
  LOG_LEVEL: z.enum(['fatal', 'error', 'warn', 'info', 'debug', 'trace', 'silent']).default('info'),
});

const _env = envSchema.safeParse(process.env);

if (!_env.success) {
  console.error('❌ Invalid environment variables:', _env.error.format());
  process.exit(1);
}

export const env = _env.data;
```

## 3. Observability & Health

### Logger (Pino)
**File**: `src/infrastructure/observability/logger.ts`
```typescript
import pino from 'pino';
import { env } from '../config/env';

export const logger = pino({
  level: env.LOG_LEVEL,
  transport: env.NODE_ENV === 'development' ? { target: 'pino-pretty' } : undefined,
  base: {
    env: env.NODE_ENV,
    service: 'elite-api',
  },
});
```

### Health Check Endpoints
**File**: `src/infrastructure/web/routes/health.routes.ts`
```typescript
import { Router } from 'express';
import { db } from '../../persistence/database';

const router = Router();

router.get('/live', (_, res) => res.status(200).json({ status: 'live' }));

router.get('/ready', async (_, res) => {
  try {
    await db.$queryRaw`SELECT 1`;
    return res.status(200).json({ status: 'ready', database: 'connected' });
  } catch (err) {
    return res.status(503).json({ status: 'down', database: 'disconnected' });
  }
});

export { router as healthRouter };
```

## 4. Enterprise Security & Middleware Setup

**File**: `src/infrastructure/web/app.ts`
```typescript
import express from 'express';
import helmet from 'helmet';
import cors from 'cors';
import rateLimit from 'express-rate-limit';
import { logger } from '../observability/logger';
import { pinoHttp } from 'pino-http';
import { crypto } from 'crypto';

const app = express();

app.use(pinoHttp({
  logger,
  genReqId: (req) => req.headers['x-correlation-id'] || crypto.randomUUID(),
}));

app.use(helmet());
app.use(cors({ origin: env.NODE_ENV === 'production' ? 'https://trusted.com' : '*' }));
app.use(express.json());

app.use(rateLimit({
  windowMs: 15 * 60 * 1000,
  max: 100,
  message: 'Too many requests, please try again later.',
}));

// Routes...

// Global Error Handler
app.use((err: any, req: any, res: any, next: any) => {
  logger.error({ err, path: req.path }, 'Unhandled error');
  const status = err.status || 500;
  const message = env.NODE_ENV === 'production' ? 'Internal Server Error' : err.message;
  res.status(status).json({ error: message });
});

export { app };
```

## 5. Graceful Shutdown Engine

**File**: `src/infrastructure/web/server.ts`
```typescript
import { app } from './app';
import { env } from '../config/env';
import { logger } from '../observability/logger';
import { db } from '../persistence/database';

const server = app.listen(env.PORT, () => {
  logger.info(`🚀 Server ready at http://localhost:${env.PORT}`);
});

const shutdown = async (signal: string) => {
  logger.info(`${signal} received. Starting graceful shutdown...`);
  
  server.close(async () => {
    logger.info('HTTP server closed.');
    try {
      await db.$disconnect();
      logger.info('Database connection closed.');
      process.exit(0);
    } catch (err) {
      logger.error('Error during shutdown', err);
      process.exit(1);
    }
  });

  // Force shutdown after 10s
  setTimeout(() => {
    logger.fatal('Could not close connections in time, forcefully shutting down');
    process.exit(1);
  }, 10000);
};

process.on('SIGTERM', () => shutdown('SIGTERM'));
process.on('SIGINT', () => shutdown('SIGINT'));
```

## 6. Linting, Formatting & Hooks

### eslint.config.js (Flat Config)
```javascript
import ts from '@typescript-eslint/eslint-plugin';
import tsParser from '@typescript-eslint/parser';
import prettier from 'eslint-config-prettier';

export default [
  {
    files: ['src/**/*.ts'],
    languageOptions: {
      parser: tsParser,
      parserOptions: {
        project: './tsconfig.json',
      },
    },
    plugins: {
      '@typescript-eslint': ts,
    },
    rules: {
      ...ts.configs.recommended.rules,
      ...prettier.rules,
      '@typescript-eslint/no-explicit-any': 'error',
      'no-console': 'error',
    },
  },
];
```

### .prettierrc
```json
{
  "semi": true,
  "trailingComma": "all",
  "singleQuote": true,
  "printWidth": 100,
  "tabWidth": 2
}
```

### Husky & lint-staged
**File**: `.husky/pre-commit`
```bash
npx lint-staged
```
**File**: `package.json`
```json
{
  "lint-staged": {
    "src/**/*.ts": [
      "eslint --fix",
      "prettier --write"
    ]
  }
}
```

## Requirements (Constitution Compliance)

- **NFR-001**: **Configuration**: MUST use a centralized, typed config module. No direct `process.env`.
- **NFR-002**: **Observability**: MUST use structured logging (Pino) for all layers. No `console.log`.
- **NFR-003**: **Testing**: MUST have unit tests for Domain/Application and functional tests for Infrastructure.
- **NFR-004**: **Style**: MUST follow `kebab-case` naming and pass ESLint/Prettier checks.

## Success Criteria

- **SC-001**: Docker images are smaller than 200MB in production (distroless).
- **SC-002**: System fails to start if any environment variable is missing.
- **SC-003**: All logs are in JSON format and include a `correlation-id`.
- **SC-004**: Graceful shutdown closes all DB connections within 10 seconds.
