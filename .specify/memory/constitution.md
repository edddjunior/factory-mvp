<!--
SYNC IMPACT REPORT
Version change: 1.0.0 → 1.2.0
List of modified principles:
- Core Principles: Added sections VI, VII, VIII, and IX to incorporate senior practices from 'waldemarnt/node-typescript-api' and 12-Factor principles.
Added sections:
- VI. Configuration Management (12-Factor III)
- VII. Advanced Testing Strategy
- VIII. Production Observability (12-Factor XI)
- IX. Style Guide
Removed sections: None
Templates requiring updates:
- .specify/templates/plan-template.md (✅ updated)
- .specify/templates/spec-template.md (✅ updated)
- .specify/templates/tasks-template.md (✅ updated)
Follow-up TODOs: None
-->

# Lab Architecture Constitution

## Core Principles

### I. Clean Layered Architecture
The application must be divided into three strictly decoupled layers: **Domain**, **Application**, and **Infrastructure**.
- **Domain**: Pure business logic (Entities, Value Objects, Domain Services). It MUST NOT depend on any external library or other layers.
- **Application**: Orchestration layer (Use Cases). It depends only on Domain.
- **Infrastructure**: Implementation details (Frameworks, Persistence, External APIs, Web). It depends on Application and Domain.

**Rationale**: Inspired by Java Clean Architecture standards to ensure long-term maintainability, testability, and independence from technology choices.

### II. Granular Use-Case Pattern
Every business action MUST be encapsulated in a single, focused Use Case in the Application layer.
- Follow the "One Action, One File" rule derived from the JS MVP organization to prevent monolithic services.
- Use Case names MUST be declarative and reflect the business action (e.g., `CreateUser`, `ProcessOrder`).

**Rationale**: Combines JS pragmatism with rigid separation to maximize readability, simplify debugging, and reduce merge conflicts.

### III. Pragmatic Validation & Error Handling
All inputs MUST be validated at the entry point of the Infrastructure layer (e.g., Web Controllers) before reaching the Application layer.
- Errors must be caught and transformed into standardized, type-safe error objects.
- Use explicit HTTP status codes that match the business failure (e.g., 400 for validation, 404 for missing resources).

**Rationale**: Adopts the robust error-handling patterns of the JS MVP to prevent corrupt data entry and provide a consistent API experience.

### IV. Dependency Injection & Interface-Based Decoupling
All external dependencies (Database, Mailing, External APIs) MUST be accessed via interfaces defined in the Domain or Application layers.
- Concrete implementations MUST be injected via constructors (Constructor Injection).
- Infrastructure MUST NOT leak implementation details (e.g., SQL queries, API client specifics) into upper layers.

**Rationale**: Extracts Java's decoupling concepts to enable easy mocking for unit tests and infrastructure flexibility.

### V. Strict TypeScript Integrity
The project MUST leverage TypeScript's full power to ensure architectural safety and developer confidence.
- **No `any`**: Explicitly type all variables, parameters, and returns.
- **Exhaustive Types**: Use Discriminated Unions and Type Guards for complex state management.
- **Layer-Specific Models**: Use Mappers to convert between Domain Entities and DTOs to avoid leaking internal structures.

**Rationale**: Ensures that the pragmatism of JS is fortified with the rigid type safety of modern software engineering.

### VI. Configuration Management (12-Factor III)
The application MUST strictly separate configuration from code.
- **No `process.env`**: Direct usage of `process.env` in the business logic or infrastructure is strictly prohibited.
- **Centralized & Typed**: All environment variables must be mapped to a centralized, strongly-typed configuration module.
- **Fail-Fast Validation**: Configuration MUST be validated during application bootstrap. If any required variable is missing or invalid, the process must terminate immediately.

**Rationale**: Prevents "invisible" runtime failures and ensures the application is predictable across different environments.

### VII. Advanced Testing Strategy
Testing is a core part of the development cycle, separated by scope and responsibility.
- **Unit Tests**: Mandatory for **Domain** (logic) and **Application** (use-cases) layers. They must be isolated, fast, and use mocks for any external dependency.
- **Functional/E2E Tests**: Mandatory for the **Infrastructure** layer. Use tools like `supertest` to validate HTTP endpoints, ensuring the entire stack (from route to DB) works as expected.

**Rationale**: Ensures business rules are correct in isolation while guaranteeing that the exposed interfaces are functional.

### VIII. Production Observability (12-Factor XI)
The application must be transparent and easy to monitor in production.
- **No `console.log`**: Standard output functions are prohibited.
- **Structured Logging**: Use a production-grade structured logger (e.g., `pino`). Logs must be output as JSON for easy ingestion by observability platforms.
- **Logger Injection**: Loggers must be injected into infrastructure components, allowing for contextual logging (e.g., request IDs) and easier testing.

**Rationale**: Treats logs as event streams, enabling advanced analysis and faster incident response.

### IX. Style Guide
Code uniformity is essential for scaling teams and maintaining codebase health.
- **Tooling**: Enforce `ESLint` using the Flat Config system and `Prettier` for consistent formatting.
- **File Naming**: Use `kebab-case` for all files and directories (e.g., `user-repository.ts`, `auth-service/`).
- **Standardization**: Adhere to established project patterns for naming classes (PascalCase) and variables/methods (camelCase).

**Rationale**: Minimizes friction during code reviews and ensures the repository remains professional and cohesive.

## Architecture Constraints

- **Source Layout**: MUST follow the `src/{domain,application,infrastructure}` structure.
- **Mappers**: Every layer boundary (Infrastructure <-> Application) MUST use a Mapper to prevent model leakage.
- **Dependency Flow**: Arrows MUST point inwards (Infrastructure -> Application -> Domain).

## Development Workflow

- **TDD Mandatory**: Write failing tests (Unit for Domain, Integration for Infrastructure) before implementation.
- **Granular Commits**: Commit each use case implementation separately.
- **Code Review**: Every PR must be checked for layer violations and interface leakage.

## Governance

- The Constitution supersedes all other local practices.
- Amendments require a version bump (MAJOR for removals/redefinitions, MINOR for additions, PATCH for clarifications).
- All implementation plans must include a "Constitution Check" section to justify any necessary deviations.

**Version**: 1.2.0 | **Ratified**: 2026-05-19 | **Last Amended**: 2026-05-19
