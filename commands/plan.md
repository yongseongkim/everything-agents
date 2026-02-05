---
description: Create a detailed implementation plan before writing code
---

# /plan Command

Create a comprehensive implementation plan for the requested feature or change.

## Instructions

1. **Analyze the Request**
   - Parse all requirements from the user's request
   - Identify any ambiguities or missing information
   - List assumptions being made

2. **Research the Codebase**
   - Find relevant existing code patterns
   - Identify files that will need modification
   - Check for similar implementations to follow

3. **Create the Plan**
   - Break down into discrete, testable steps
   - Order steps by dependency
   - Identify potential risks

4. **Output Format**

```markdown
# Implementation Plan: [Feature Name]

## Requirements
- [ ] Requirement 1
- [ ] Requirement 2

## Files to Modify
| File | Changes |
|------|---------|
| path/file | Description |

## Files to Create
| File | Purpose |
|------|---------|
| path/file | Description |

## Steps

### Step 1: [Name]
- Goal: What this achieves
- Files: Which files to touch
- Tests: What tests to write

### Step 2: [Name]
...

## Risks
| Risk | Mitigation |
|------|------------|
| Risk | How to handle |
```

5. **Get Approval**
   - Present plan to user
   - Wait for confirmation before implementing
   - Address any concerns or modifications

## Usage

```
/plan Add user authentication with JWT
/plan Refactor the payment module to use Stripe
/plan Fix the race condition in the cache layer
```
