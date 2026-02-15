# everything-agents

Complete code agent configuration collection (Claude Code, Codex, ...) - agents, skills, hooks, commands, rules, MCPs.

## Languages

Kotlin (server-side) | Rust (general) | TypeScript (frontend/Node.js) | Python

## Structure

```
everything-agents/
├── AGENTS.md              # Overview + references rules/
├── CLAUDE.md              # Claude-Code-specific instructions
├── agents/                # 6 agents
├── commands/              # 5 commands
├── rules/
│   ├── common/rules.md    # Code style, testing, git, agents, performance
│   ├── kotlin/kotlin.md
│   ├── rust/rust.md
│   ├── python/python.md
│   └── typescript/typescript.md
├── global/                # User-level settings
├── hooks/                 # Pre/post hooks
├── docs/                  # Setup guide
└── README.md
```
