# Agent Usage Rules

## When to Use Agents

| Task Type | Agent | Trigger |
|-----------|-------|---------|
| Complex feature | planner | >3 files, unclear scope |
| Architecture decision | architect | System design, new patterns |
| New implementation | tdd-guide | Any new functionality |
| Before merge | code-reviewer | All PRs, significant changes |
| Security-sensitive | security-reviewer | Auth, payments, data handling |
| Build failures | build-error-resolver | Compilation/type errors |
| Code cleanup | refactor-cleaner | Dead code, refactoring |
| Doc maintenance | doc-updater | API changes, new features |

## Agent Selection

### Planning Phase
```
User request → planner → architect (if complex) → Implementation
```

### Implementation Phase
```
tdd-guide → Write tests → Implement → code-reviewer
```

### Maintenance Phase
```
refactor-cleaner → doc-updater → code-reviewer
```

## Orchestration Guidelines

### Sequential (dependent tasks)
```
1. planner: Create implementation plan
2. tdd-guide: Write tests for step 1
3. code-reviewer: Review implementation
```

### Parallel (independent tasks)
```
- security-reviewer: Check auth module
- code-reviewer: Review API endpoints
- doc-updater: Update API docs
```

## Agent Communication

### Input Quality
- Provide clear, specific tasks
- Include relevant context
- Specify expected output format

### Output Handling
- Verify agent recommendations
- Cross-check with other agents when appropriate
- Escalate conflicts to user

## Cost Optimization

| Model | Use Case | Cost |
|-------|----------|------|
| haiku | Simple formatting, quick checks | Low |
| sonnet | Standard development, reviews | Medium |
| opus | Complex architecture, critical decisions | High |

### Guidance
- Start with lower-cost models
- Escalate only when needed
- Use opus for final review of critical changes

## Agent Limitations

- Agents have limited context window
- Complex tasks may need splitting
- Cross-agent memory is not preserved
- Always verify security-sensitive recommendations
