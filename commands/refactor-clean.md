---
description: Clean up dead code, unused imports, and refactor for clarity
---

# /refactor-clean Command

Identify and remove dead code, clean up unused imports, and improve code organization.

## Instructions

### 1. Scan for Issues

**Dead Code**
```bash
# Python
vulture src/
autoflake --check -r src/

# TypeScript
npx ts-prune

# Go
staticcheck ./...
```

**Unused Imports**
- Check each import has references
- Remove wildcard imports where possible

**Code Smells**
- Functions > 50 lines
- Nesting > 3 levels
- Duplicated blocks

### 2. Cleanup Actions

- Remove unused functions/variables
- Remove commented-out code
- Remove unused imports
- Simplify complex conditionals
- Extract long functions

### 3. Safety Checks

Before changes:
```bash
# Run tests
pytest tests/
npm test
go test ./...
```

After changes:
```bash
# Verify tests still pass
# Check git diff for unintended changes
```

### 4. Output Format

```markdown
# Cleanup Report

## Summary
- Files analyzed: X
- Issues found: Y
- Issues fixed: Z

## Dead Code Removed
| File | Item | Reason |
|------|------|--------|
| utils.py | old_func() | No references |

## Unused Imports Removed
| File | Import |
|------|--------|
| main.py | import os |

## Refactoring Applied
| File | Change |
|------|--------|
| handler.py | Extracted validate() |

## Tests
✅ All tests passing
```

## Guidelines

- Run tests before AND after
- One type of change per commit
- Preserve public API behavior
- Check for dynamic/reflection usage

## Usage

```
/refactor-clean src/utils/
/refactor-clean --unused-imports
/refactor-clean --dead-code
```
