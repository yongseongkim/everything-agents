---
description: Verified commit-push-PR workflow ensuring all expected changes are included
---

# /commit-pr Command

Create a verified commit, push to remote, and open a pull request.

## Instructions

This command ensures ALL expected changes are included before committing.

### 1. Pre-Commit Verification

```bash
# Check all changes
git status

# Review staged files
git diff --cached --name-only

# Review unstaged files
git diff --name-only
```

**Verification Checklist**
- [ ] All files mentioned in task are included
- [ ] No unintended files staged
- [ ] No sensitive files (.env, credentials)
- [ ] No debug statements (console.log, print)
- [ ] Tests pass

### 2. Stage Changes

```bash
# Stage specific files (preferred)
git add path/to/file1.py path/to/file2.py

# Or stage all (with caution)
git add -A
```

### 3. Create Commit

```bash
git commit -m "type(scope): description

- Detail 1
- Detail 2

Co-Authored-By: Claude <noreply@anthropic.com>"
```

**Commit Types**: feat, fix, docs, style, refactor, test, chore

### 4. Push to Remote

```bash
# Create branch if needed
git checkout -b feature/branch-name

# Push with upstream tracking
git push -u origin feature/branch-name
```

### 5. Create Pull Request

```bash
gh pr create --title "type(scope): description" --body "## Summary
- Change 1
- Change 2

## Test Plan
- [ ] Test 1
- [ ] Test 2

## Checklist
- [ ] Tests added/updated
- [ ] Documentation updated
- [ ] No console.log/print statements"
```

### 6. Output Format

```markdown
## Commit & PR Summary

### Pre-Commit Verification
✅ All expected files present
✅ No sensitive files
✅ No debug statements
✅ Tests pass

### Commit
**Hash**: abc1234
**Message**: feat(auth): add JWT validation
**Files**:
- src/auth/jwt.py
- tests/test_jwt.py

### Push
**Branch**: feature/jwt-validation
**Remote**: origin

### Pull Request
**Title**: feat(auth): add JWT validation
**URL**: https://github.com/org/repo/pull/123
**Status**: Open
```

## Critical Rules

1. **ALWAYS verify files** before committing
2. **NEVER skip** the verification checklist
3. **List all files** in the commit summary
4. **Confirm** PR was created successfully

## Usage

```
/commit-pr
/commit-pr feat(auth): add login endpoint
/commit-pr --verify-only
```
