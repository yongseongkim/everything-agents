# Performance Rules

## Model Selection

| Model | Use For | Context |
|-------|---------|---------|
| haiku | Simple edits, formatting, quick fixes | <4K tokens |
| sonnet | Standard development, code review | <32K tokens |
| opus | Complex architecture, critical decisions | <200K tokens |

### Decision Tree
```
Is it a simple formatting/typo fix?
  → haiku

Is it standard coding work?
  → sonnet

Is it complex architecture or critical security?
  → opus
```

## Context Management

### Keep Context Focused
- Only load files you need
- Use specific file reads over directory scans
- Close files after use
- Summarize large outputs

### Reduce Token Usage
```python
# Instead of loading entire file
content = read_file("large_file.py")

# Read specific sections
content = read_file("large_file.py", lines=(100, 150))
```

## Efficient Patterns

### Parallel Tool Calls
When tasks are independent, call tools in parallel:
```
# Good - parallel
[Read file1.py] [Read file2.py] [Read file3.py]

# Avoid - sequential when not needed
Read file1.py → Read file2.py → Read file3.py
```

### Batch Operations
```bash
# Good - single command
git add file1.py file2.py file3.py && git commit -m "msg"

# Avoid - multiple round trips
git add file1.py
git add file2.py
git add file3.py
git commit -m "msg"
```

### Targeted Searches
```bash
# Good - specific pattern
grep -r "def authenticate" --include="*.py" src/auth/

# Avoid - broad search
grep -r "def" src/
```

## Task Optimization

### Agent Usage
- Use specialized agents for complex tasks
- Let agents work autonomously
- Avoid micro-managing agent actions

### Caching
- Reuse search results within session
- Don't re-read unchanged files
- Cache expensive computations

## Anti-Patterns

| Anti-Pattern | Problem | Solution |
|--------------|---------|----------|
| Loading entire codebase | Token waste | Load only needed files |
| Using opus for simple tasks | Cost waste | Match model to task |
| Sequential independent calls | Time waste | Parallelize |
| Repeated file reads | Redundancy | Cache results |
| Broad regex searches | Slow, noisy | Specific patterns |
