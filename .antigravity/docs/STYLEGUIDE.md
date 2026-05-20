# 📏 Project Styleguide

This document defines the coding and documentation standards for this project.

## 📁 Naming Conventions

- **Directories & Files**: `kebab-case` (e.g., `user-repository.ts`, `auth-service/`)
- **Classes & Types**: `PascalCase` (e.g., `UserService`, `UserIdentity`)
- **Variables & Functions**: `camelCase` (e.g., `getUserById`, `isVerified`)
- **Constants & Enums**: `UPPER_SNAKE_CASE` (e.g., `MAX_RETRIES`, `UserRole.ADMIN`)

## 📝 Documentation Standards

- **Language**: English (Technical)
- **Tone**: Professional, objective, and concise.
- **Markdown**: 
  - Use clear, descriptive headings.
  - Avoid hyperbolic language (e.g., "Elite", "Hyper", "Silicon Valley").
  - Use GitHub-style alerts (Note, Tip, Important, Warning, Caution) sparingly for emphasis.
- **Comments**: 
  - Use TSDoc/JSDoc for public APIs.
  - Explain *why*, not *what* (the code should explain *what*).

## 🛠️ Automation & Harness (Shell Scripts)

- **Language**: Bash
- **Best Practices**:
  - Start with `#!/bin/bash`.
  - Use `set -e` for fail-fast execution.
  - Quote all variables to prevent word splitting.
  - Use `[[ ]]` instead of `[ ]` for conditionals.
- **Headers**: Every script must have a clear header describing its purpose and version.

## 🏗️ Architecture Standards

- **Pattern**: Clean Architecture / Hexagonal Architecture.
- **Isolation**: 
  - **Domain**: Pure business logic, no external dependencies.
  - **Application**: Use cases and service orchestration.
  - **Infrastructure**: Implementations of interfaces (DB, API, Loggers).
- **Dependency Flow**: Inner circles (Domain) must not depend on outer circles (Infrastructure).

## 🧪 Testing Standards

- **Unit Tests**: Focus on single components/functions (Vitest).
- **Functional Tests**: Test end-to-end flows or integration points.
- **Coverage**: Aim for high coverage in Domain and Application layers.
