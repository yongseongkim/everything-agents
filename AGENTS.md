# Everything Agents

Complete code agent configuration collection for Claude Code and Codex.

## Languages

Kotlin (server-side) | Rust (general) | TypeScript (frontend/Node.js) | Python

## Rules

- Common rules: `rules/common/rules.md`
- Language-specific: `rules/<lang>/<lang>.md`

## Agents (6)

| Agent | Purpose |
|-------|---------|
| planner | Multi-step implementation planning |
| architect | System design decisions |
| tdd-guide | Test-first development |
| code-reviewer | Code quality review |
| build-error-resolver | Build error diagnosis |
| doc-updater | Documentation maintenance |

## Commands (5)

| Command | Purpose |
|---------|---------|
| `/plan` | Create implementation plan before coding |
| `/tdd` | Enforce test-driven development |
| `/code-review` | Review code for quality |
| `/build-fix` | Resolve build errors |
| `/commit-pr` | Verified commit-push-PR workflow |
