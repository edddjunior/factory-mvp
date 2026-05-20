# AGENTS.md - Automation Blueprint

This file defines the orchestration of our automated development workflow.

## 🤖 Agent Profiles (Router Pattern)

To optimize performance and token usage, we operate with specialized profiles:

| Agent | Suggested Model | Function |
| :--- | :--- | :--- |
| **Architect** | Gemini 1.5 Pro | Analyzes GitHub Issues, builds Technical Specs in `tasks.md`. |
| **Coder** | Gemini 1.5 Flash | Writes code based on the Spec. Focused on speed and cost. |
| **Validator** | Local / MCP | Runs tests and linter locally via edge scripts. |
| **Reviewer** | Gemini 1.5 Pro | Reviews the final Diff against architecture rules. |
| **Integrator** | Gemini 1.5 Flash | Manages Branches, Commits, PRs, and closes GitHub Issues. |
| **Guardian** | Automated Skill | Executes the full harness and ensures 0 code smells. |

## 🛠️ Automation Skills

We have a set of native tools integrated into a single unified entry point `hub.sh` to ensure consistency:

- **Hub Orchestrator (`.antigravity/harness/hub.sh`)**: The core CLI for all automated SDLC operations (`ingest`, `spec-check`, `pre-flight`, `compress`, `validate`, `stats`, `docs`, `visualize`, `deliver`).
- **Guardian**: Triggered via `hub.sh validate`. Runs Linter, Tests (Unit/Coverage), and layer validation.
- **DocGen**: Triggered via `hub.sh docs`. Generates automatic technical documentation based on folder structure and types.
- **Spec-Consultant**: Uses the `best-practices.json` shard for code review.

## 🔗 MCP Connectivity
...

To activate total integration, use the official MCP server:

1. **GitHub:** `npx @modelcontextprotocol/server-github` (Requires `GITHUB_PERSONAL_ACCESS_TOKEN`)

## 🏗️ Context Sharding (On-Demand Injection)

Do not load all rules at once. Use context flags:

- **Architecture:** `--context=.antigravity/specs/architecture.json`
- **Domain:** `--context=.antigravity/specs/domain.json`
- **Infrastructure:** `--context=.antigravity/specs/infrastructure.json`
- **Tests/DoD:** `--context=.antigravity/specs/testing.json`
- **Styleguide:** `--context=.antigravity/docs/STYLEGUIDE.md`
- **GitHub:** `--context=.antigravity/specs/github.json`

## 🔄 SDD Flow (Spec-Driven Development)

1. **Ingestion:** The `Architect` consumes the Issue via MCP, and runs `hub.sh ingest`.
2. **Spec:** The `Architect` generates `tasks.md` with Acceptance Criteria and Harness.
3. **Coding:** The `Coder` implements, loading only necessary shards.
4. **Spec Validation:** The `Reviewer` runs `hub.sh spec-check` to review code against the `best-practices.json` shard.
5. **Validation:** The `Validator` runs `hub.sh pre-flight` for fast feedback, followed by `hub.sh validate`.
6. **Self-Healing:** If the `Validator` fails, the structured error goes back to the `Coder`.
7. **Delivery:** The `Integrator` generates final metrics (`hub.sh stats`, `hub.sh docs`) and delivers via `hub.sh deliver`.

## 📏 Core Rules

- **Fail-Fast:** If the Architect's plan is ambiguous, stop immediately.
- **Contract First:** Interface/Test first, then implementation.
- **Structured Error:** Errors must be returned as JSON to the agent.
- **Always Use the Hub:** Agents must automatically use `.antigravity/harness/hub.sh` instead of calling loose scripts individually.

## 🚀 Starting a New Project

When bootstrapping a new project using this pipeline:
1. Initialize the new repository and copy the `.antigravity/` folder to the root.
2. Update `.antigravity/harness.json` to reflect the new `project_name` and the specific `stack` you are using.
3. If using a new stack, create a new folder under `.antigravity/stacks/<your-stack>/` with the specific implementation of the skills (`guardian.sh`, `doc_gen.sh`, etc.).
4. The generic wrappers in `.antigravity/skills/` will automatically delegate to your stack based on the `harness.json` configuration.
5. AI Agents: **ALWAYS** read `.antigravity/harness.json` and `AGENTS.md` to self-configure when entering a new workspace.
