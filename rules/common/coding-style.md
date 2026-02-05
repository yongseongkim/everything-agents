# Coding Style Rules

## File Organization

- **One responsibility per file** - Each file should have a single, clear purpose
- **Maximum 300 lines** - Split larger files into focused modules
- **Consistent structure** - Imports → Constants → Types → Functions → Exports
- **Group related code** - Keep related functions/classes together

## Naming Conventions

| Element | Convention | Example |
|---------|------------|---------|
| Files | kebab-case | `user-service.ts` |
| Classes | PascalCase | `UserService` |
| Functions | camelCase (JS/TS), snake_case (Python/Go) | `getUser`, `get_user` |
| Constants | UPPER_SNAKE_CASE | `MAX_RETRIES` |
| Private | Leading underscore | `_internalHelper` |

## Code Quality

### Immutability First
```typescript
// Prefer
const items = [...existingItems, newItem];

// Avoid
existingItems.push(newItem);
```

### Pure Functions
```python
# Prefer - no side effects
def calculate_total(items: list[Item]) -> float:
    return sum(item.price for item in items)

# Avoid - modifies external state
def calculate_total(items: list[Item]) -> float:
    global total_count
    total_count += len(items)
    return sum(item.price for item in items)
```

### Early Returns
```python
# Prefer
def process(data):
    if not data:
        return None
    if not data.is_valid:
        return None
    return transform(data)

# Avoid
def process(data):
    if data:
        if data.is_valid:
            return transform(data)
    return None
```

### No Magic Numbers
```python
# Prefer
MAX_RETRY_ATTEMPTS = 3
if retry_count >= MAX_RETRY_ATTEMPTS:
    raise RetryLimitExceeded()

# Avoid
if retry_count >= 3:
    raise RetryLimitExceeded()
```

## Error Handling

- **Be specific** - Catch specific exceptions, not generic ones
- **Fail fast** - Validate early, fail with clear messages
- **Don't swallow errors** - Log or re-raise, never ignore silently
- **Clean up resources** - Use try/finally or context managers

```python
# Good
try:
    result = api.fetch(url)
except HTTPError as e:
    logger.error(f"API request failed: {e}")
    raise ServiceUnavailable() from e

# Bad
try:
    result = api.fetch(url)
except:
    pass
```

## Comments

- **Self-documenting code** - Good names > comments
- **Why, not what** - Explain reasoning, not mechanics
- **Keep updated** - Stale comments are worse than none
- **No commented code** - Use version control instead
