# Setup Guide

## Quick Start

### 1. Clone the Repository

```bash
git clone https://github.com/yourusername/everything-agents.git
cd everything-agents
```

### 2. Run Installation Script

```bash
chmod +x scripts/install.sh
./scripts/install.sh
```

The script will:
- Create symlinks for agents, commands, and rules to `~/.claude/`
- Optionally install global settings
- Back up any existing configurations

### 3. Verify Installation

```bash
# Check symlinks
ls -la ~/.claude/agents/
ls -la ~/.claude/commands/
ls -la ~/.claude/rules/
```

## Manual Installation

If you prefer manual setup:

### Agents

```bash
mkdir -p ~/.claude/agents
ln -s /path/to/everything-agents/agents/*.md ~/.claude/agents/
```

### Commands

```bash
mkdir -p ~/.claude/commands
ln -s /path/to/everything-agents/commands/*.md ~/.claude/commands/
```

### Rules

```bash
mkdir -p ~/.claude/rules/common
mkdir -p ~/.claude/rules/python
mkdir -p ~/.claude/rules/typescript
mkdir -p ~/.claude/rules/golang

ln -s /path/to/everything-agents/rules/common/*.md ~/.claude/rules/common/
ln -s /path/to/everything-agents/rules/python/*.md ~/.claude/rules/python/
ln -s /path/to/everything-agents/rules/typescript/*.md ~/.claude/rules/typescript/
ln -s /path/to/everything-agents/rules/golang/*.md ~/.claude/rules/golang/
```

## Configuration Files

### CLAUDE.md (Project-level)

The `CLAUDE.md` file in the repository root contains project-specific instructions. Claude Code automatically reads this file when working in the project directory.

Keep this file in your project repository for project-specific rules.

### ~/.claude/CLAUDE.md (Global)

The global `CLAUDE.md` file applies to all projects. Install it with:

```bash
cp global/user-CLAUDE.md ~/.claude/CLAUDE.md
```

### settings.json

Contains Claude Code preferences:

```bash
cp global/settings.json ~/.claude/settings.json
```

Edit to customize:
- Default model
- Permissions
- Theme settings

### claude.json (MCP Servers)

Configure MCP servers:

```bash
cp global/claude.json ~/.claude/claude.json
```

Update with your API tokens and paths.

### hooks.json

Pre/post hooks for tool use:

```bash
cp hooks/hooks.json ~/.claude/hooks.json
```

## Available Components

### Agents (8)

| Agent | Purpose |
|-------|---------|
| planner | Implementation planning |
| architect | System design |
| tdd-guide | Test-driven development |
| code-reviewer | Code quality review |
| security-reviewer | Security analysis |
| build-error-resolver | Build error fixes |
| refactor-cleaner | Code cleanup |
| doc-updater | Documentation maintenance |

### Commands (6)

| Command | Description |
|---------|-------------|
| `/plan` | Create implementation plans |
| `/tdd` | Test-driven development workflow |
| `/code-review` | Review code quality |
| `/build-fix` | Fix build errors |
| `/refactor-clean` | Clean up dead code |
| `/commit-pr` | Verified commit and PR workflow |

### Rules

**Common** (apply to all languages):
- coding-style.md
- security.md
- testing.md
- git-workflow.md
- agents.md
- performance.md

**Language-specific**:
- python/python.md
- typescript/typescript.md
- golang/golang.md

## Updating

To update to the latest version:

```bash
cd /path/to/everything-agents
git pull
```

Since files are symlinked, updates are automatic.

## Uninstalling

```bash
# Remove symlinks
rm -rf ~/.claude/agents
rm -rf ~/.claude/commands
rm -rf ~/.claude/rules

# Restore backups if needed
# Check ~/.claude/backup_* directories
```

## Customization

### Adding New Agents

Create a new file in `agents/`:

```markdown
---
name: my-agent
description: What this agent does
model: sonnet
tools:
  - Read
  - Write
---

# My Agent

Instructions for the agent...
```

### Adding New Commands

Create a new file in `commands/`:

```markdown
---
description: What this command does
---

# /my-command

Instructions for the command...
```

### Adding New Rules

Create a new file in the appropriate rules directory:

```markdown
# My Rule

Guidelines and requirements...
```

## Troubleshooting

### Symlinks Not Working

Ensure the repository path is absolute:

```bash
# Check symlink targets
ls -la ~/.claude/agents/
```

### Commands Not Appearing

Verify frontmatter format:

```yaml
---
description: Must have a description
---
```

### Agents Not Loading

Check agent frontmatter:

```yaml
---
name: required
description: required
tools:
  - AtLeastOneTool
---
```
