---
description: Enforce test-driven development workflow for new features
---

# /tdd Command

Implement features using strict test-driven development methodology.

## Instructions

Follow the Red-Green-Refactor cycle:

### 1. Red Phase - Write Failing Test

```markdown
## Test First

Writing test for: [feature description]

**Test File**: tests/test_[feature].py
```

- Write the test before any implementation
- Test should fail for the correct reason
- Test should be minimal and focused

### 2. Green Phase - Minimal Implementation

```markdown
## Implementation

Making test pass with minimal code.

**Implementation File**: src/[feature].py
```

- Write only enough code to pass the test
- Don't optimize or refactor yet
- Focus on correctness

### 3. Refactor Phase - Clean Up

```markdown
## Refactoring

Improving code while keeping tests green.

**Changes**:
- [List refactoring changes]
```

- Improve code quality
- Remove duplication
- Run tests after each change

## Workflow

1. **Understand the feature** - What behavior needs to be implemented
2. **Write test** - Define expected behavior in test form
3. **Run test** - Verify it fails (red)
4. **Implement** - Minimal code to pass
5. **Run test** - Verify it passes (green)
6. **Refactor** - Improve code quality
7. **Run tests** - Verify still passing
8. **Repeat** - Next test case

## Test Structure

```python
def test_[unit]_[situation]_[expected]():
    # Situation
    [setup test data and context]

    # Expected
    result = [call function under test]
    assert [expected outcome]
```

## Coverage Requirements

- New code: 90% minimum
- Critical paths: 100%
- Run `pytest --cov` to verify

## Usage

```
/tdd Implement user registration
/tdd Add password validation
/tdd Create order processing logic
```
