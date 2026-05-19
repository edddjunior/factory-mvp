# Tasks: Boilerplate 2.0.0 Elite Industrial

**Input**: Design documents from `/specs/boilerplate-2.0.0-elite-industrial/`

**Prerequisites**: plan.md (required), spec.md (required)

**Organization**: Tasks are grouped by logical infrastructure modules to ensure a stable foundation for the boilerplate.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Infrastructure Module (e.g., CORE, WEB, OBS, SEC)

## Path Conventions

- **Domain**: `src/domain/`
- **Application**: `src/application/`
- **Infrastructure**: `src/infrastructure/`
- **Tests**: `tests/unit/`, `tests/functional/`

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Project initialization, Linting, and Docker environment

- [x] T001 [P] [CORE] Create directory structure: `src/{domain,application,infrastructure/{config,observability,persistence,web/routes}}`
- [x] T002 [CORE] Initialize `package.json` with Node 20, TypeScript 5, and elite dependencies (express, zod, pino, helmet, cors)
- [x] T003 [P] [CORE] Configure `eslint.config.js` (Flat Config) and `.prettierrc` for strict standard enforcement
- [x] T004 [P] [CORE] Setup Husky and `lint-staged` for pre-commit validation in `.husky/` and `package.json`
- [ ] T005 [P] [CORE] Implement Multi-Stage `Dockerfile` (deps, builder, runner-distroless)
- [ ] T006 [P] [CORE] Implement `docker-compose.yml` with PostgreSQL 15 and healthcheck

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Core modules required for application bootstrap

- [x] T007 [CORE] Implement Fail-Fast environment validation in `src/infrastructure/config/env.ts` using Zod
- [x] T008 [OBS] Implement structured logging with Pino in `src/infrastructure/observability/logger.ts`
- [x] T009 [SEC] Setup Express application with Security Middlewares (Helmet, CORS, Rate Limit) in `src/infrastructure/web/app.ts`
- [x] T010 [OBS] Implement `pino-http` middleware with Correlation ID generation in `src/infrastructure/web/app.ts`
- [x] T011 [CORE] Setup Database client/persistence in `src/infrastructure/persistence/database.ts`
- [x] T012 [WEB] Implement Health Check routes (`/live`, `/ready`) with real DB check in `src/infrastructure/web/routes/health.routes.ts`
- [x] T013 [CORE] Implement Global Error Handler with production masking in `src/infrastructure/web/app.ts`
- [x] T014 [CORE] Implement Server entry point with Graceful Shutdown engine in `src/infrastructure/web/server.ts`

**Checkpoint**: Base Infrastructure ready - the boilerplate skeleton is functional and compliant with Constitution v1.2.0.

---

## Phase 3: Validation & Testing

**Purpose**: Verifying the industrial standards of the boilerplate

- [x] T015 [CORE] Create Functional Test for Health Check endpoints in `tests/functional/health.test.ts` using `supertest`
- [x] T016 [CORE] Create Functional Test to verify Fail-Fast config (process.exit on missing env) in `tests/functional/config.test.ts`
- [x] T017 [OBS] Verify structured JSON logging format and Correlation ID propagation in functional tests
- [x] T018 [SEC] Verify Security Headers (Helmet) and Rate Limiting via `supertest` in `tests/functional/security.test.ts`
- [ ] T019 [CORE] Verify Graceful Shutdown by simulating `SIGTERM` in a controlled test script

---

## Phase 4: Polish & Documentation

**Purpose**: Final cleanup and developer onboarding

- [ ] T020 [P] [CORE] Create `README.md` with setup instructions and architecture overview
- [ ] T021 [P] [CORE] Create `.env.example` with all mandatory variables
- [ ] T022 [CORE] Final check of `kebab-case` naming convention across all files
- [ ] T023 [CORE] Run `npm run lint` and `npm run build` to ensure project integrity

---

## Dependencies & Execution Order

- **Phase 1 (Setup)**: Must be completed first to provide the environment and linting rules.
- **Phase 2 (Foundational)**:
  - T007 (Env) is a dependency for T008 (Logger) and T014 (Server).
  - T008 (Logger) is a dependency for almost all other infrastructure modules.
  - T009, T010, T013 must be done before T014 (Server).
- **Phase 3 (Validation)**: Depends on Phase 2 completion.
- **Phase 4 (Polish)**: Final phase.
