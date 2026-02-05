# Git Workflow Rules

## Branch Naming

```
<type>/<description>
```

Types: `feature`, `fix`, `refactor`, `docs`, `test`, `chore`

Examples:
- `feature/user-authentication`
- `fix/login-redirect-loop`
- `refactor/payment-module`

## Commit Messages

### Format
```
type(scope): concise description

- Detail about change 1
- Detail about change 2

Co-Authored-By: Claude <noreply@anthropic.com>
```

### Types
| Type | Use For |
|------|---------|
| feat | New features |
| fix | Bug fixes |
| docs | Documentation |
| style | Formatting (no logic change) |
| refactor | Code restructuring |
| test | Adding/updating tests |
| chore | Maintenance tasks |

### Examples
```
feat(auth): add JWT token validation

- Add token verification middleware
- Implement refresh token flow
- Add tests for edge cases

fix(cart): resolve quantity update race condition

- Use optimistic locking for cart updates
- Add retry logic for conflicts
```

## Pre-Commit Checklist

Before every commit:
- [ ] `git status` - Verify expected files
- [ ] `git diff --cached` - Review changes
- [ ] No sensitive files (.env, credentials)
- [ ] No debug statements (console.log, print)
- [ ] Tests pass
- [ ] Linting passes

## Pull Request Process

### PR Title
Same format as commit messages:
```
type(scope): description
```

### PR Body
```markdown
## Summary
Brief description of changes.

## Changes
- Change 1
- Change 2

## Test Plan
- [ ] How to test change 1
- [ ] How to test change 2

## Checklist
- [ ] Tests added/updated
- [ ] Documentation updated
- [ ] No breaking changes
```

### Review Requirements
- At least 1 approval
- All CI checks pass
- No unresolved conversations
- Up-to-date with target branch

## Critical Rules

### Never
- Force push to main/master
- Commit secrets
- Skip CI checks
- Merge without review

### Always
- Write meaningful commit messages
- Keep commits atomic (one logical change)
- Verify all expected files before commit
- Run tests before pushing
