# 🛡️ Factory Security & Guardrails

This document defines the security boundaries for autonomous agents operating in this workspace.

## 🚧 Autonomous Permissions
The agent has been granted full autonomy to perform any task within the **Development Environment**. This includes:
- Creating, modifying, and deleting files in the workspace.
- Executing shell commands (`npm`, `git`, `bash`, etc.).
- Orchestrating multi-agent workflows.

## 🛑 Production Guardrails
To prevent accidental changes to production, the following guardrails are enforced by [guardrail.sh](file:///home/edddjunior/Documents/PROJECTS/test/lab-architecture/boilerplate/.antigravity/skills/guardrail.sh):

1. **Branch Protection**: 
   - Autonomous commands are **blocked** on `master`, `main`, and `production` branches.
   - Work must be performed on feature branches (e.g., `feat/*`).

2. **Command Filtering**:
   - Commands containing keywords like `prod`, `production`, `deploy`, or `publish` are intercepted and blocked if run via the factory hub.

3. **Secret Protection**:
   - `.env.production` and other sensitive files are automatically added to `.gitignore` if detected.
   - The agent is instructed to never read or write to production-specific secrets.

4. **Human-in-the-Loop (Optional)**:
   - While the agent is autonomous in `dev`, any merge to `master` or deployment to production requires manual user approval via a Pull Request.

## 🛡️ Risk Mitigation
- **Local Validation**: All changes are validated by the `Guardian` skill before being proposed for delivery.
- **Audit Logs**: Every autonomous action is logged in the `tasks.md` and factory benchmarks.

---
*Configured for Standard Compliance - Optimized Speed, Zero Production Risk.*
