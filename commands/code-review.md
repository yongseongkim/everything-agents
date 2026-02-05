---
description: Review code for quality, security, and best practices
---

# /code-review Command

Perform a comprehensive code review on specified files or recent changes.

## Instructions

### 1. Identify Scope
- Specific files provided by user, OR
- Recent changes (`git diff HEAD~1` or staged changes)

### 2. Review Checklist

**Correctness**
- [ ] Logic handles edge cases
- [ ] Error handling is comprehensive
- [ ] No obvious bugs

**Security**
- [ ] No hardcoded secrets
- [ ] Input validation present
- [ ] No injection vulnerabilities

**Performance**
- [ ] No N+1 queries
- [ ] Appropriate data structures
- [ ] No unnecessary computations

**Maintainability**
- [ ] Code is readable
- [ ] Functions are focused
- [ ] No deep nesting
- [ ] Clear naming

**Testing**
- [ ] Tests exist for new code
- [ ] Edge cases covered

**Style**
- [ ] Follows project conventions
- [ ] No debug statements
- [ ] No commented code

### 3. Output Format

```markdown
# Code Review: [Scope]

## Summary
[Overall assessment]

## Critical Issues 🔴
Must fix before merge.

### [Issue Title]
**File**: path/file.py:42
**Problem**: Description
**Fix**: Suggested solution

## Improvements 🟡
Should fix.

### [Issue Title]
...

## Nitpicks 🟢
Optional.

### [Issue Title]
...

## Positive Notes 👍
[What was done well]
```

## Usage

```
/code-review src/auth/login.py
/code-review --staged
/code-review --last-commit
```
