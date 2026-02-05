# Testing Rules

## TDD Workflow

1. **Write failing test** - Define expected behavior
2. **Make it pass** - Minimal implementation
3. **Refactor** - Improve while green
4. **Repeat** - Next test case

## Coverage Requirements

| Scope | Minimum |
|-------|---------|
| Overall | 80% |
| New code | 90% |
| Critical paths | 100% |

Critical paths include: authentication, payments, data mutations, security controls.

## Test Structure

### Naming
```
test_<unit>_<scenario>_<expected>
```

Examples:
- `test_login_valid_credentials_returns_token`
- `test_payment_insufficient_funds_raises_error`

### Arrange-Act-Assert
```python
def test_user_creation():
    # Arrange - Setup
    user_data = {"email": "test@example.com", "name": "Test"}

    # Act - Execute
    user = create_user(user_data)

    # Assert - Verify
    assert user.email == "test@example.com"
    assert user.id is not None
```

## Test Categories

| Type | Purpose | Speed | When to Use |
|------|---------|-------|-------------|
| Unit | Single function | <100ms | Every commit |
| Integration | Module interaction | <1s | Every commit |
| E2E | Full user flows | >1s | Before deploy |

## Test Quality

### Do
- Test behavior, not implementation
- Use meaningful assertions
- Keep tests independent
- Make tests deterministic
- Cover edge cases

### Don't
- Share state between tests
- Test private methods directly
- Use sleep/delays
- Mock everything
- Write flaky tests

## Mocking Guidelines

```python
# Good - Mock at boundaries
@patch("myapp.services.external_api.fetch")
def test_process_data(mock_fetch):
    mock_fetch.return_value = {"status": "ok"}
    result = process_data()
    assert result.success

# Bad - Mock internal details
@patch("myapp.services.processor._internal_helper")
def test_process_data(mock_helper):
    # Too coupled to implementation
```

## Test Commands

```bash
# Run all tests
pytest tests/ -v

# With coverage
pytest tests/ --cov=src --cov-report=term-missing

# Fail under threshold
pytest tests/ --cov=src --cov-fail-under=80

# Run specific test
pytest tests/test_auth.py::test_login -v
```
