# Rust Rules

## Core Principles

- **Ownership & borrowing** - Prefer references (`&T`, `&mut T`) over cloning
- **Result<T, E>** for error handling with `?` operator
- **Enums with data** for state modeling
- **Pattern matching** - Prefer `match` over if-else chains for enums

## Naming

| Element | Convention | Example |
|---------|------------|---------|
| Types/Traits | PascalCase | `UserService` |
| Functions | snake_case | `get_user` |
| Constants | UPPER_SNAKE_CASE | `MAX_RETRIES` |
| Modules | snake_case | `user_service` |

## Patterns

### Error Handling
```rust
use thiserror::Error;

#[derive(Error, Debug)]
enum AppError {
    #[error("not found: {0}")]
    NotFound(String),
    #[error("validation: {0}")]
    Validation(String),
}

fn get_user(id: &str) -> Result<User, AppError> {
    let user = repository.find(id)
        .ok_or_else(|| AppError::NotFound(id.to_string()))?;
    Ok(user)
}
```

### Enums for State
```rust
enum OrderStatus {
    Pending,
    Processing { started_at: DateTime },
    Completed { result: OrderResult },
    Failed { error: String },
}
```

### Ownership
```rust
// Prefer borrowing
fn process(data: &[u8]) -> Result<Output, AppError> { ... }

// Clone only when necessary
fn take_ownership(data: Vec<u8>) -> Result<Output, AppError> { ... }
```

### Traits
```rust
trait Repository {
    fn find(&self, id: &str) -> Option<User>;
    fn save(&self, user: &User) -> Result<(), AppError>;
}
```

## Testing

`#[cfg(test)]` module pattern:
```rust
#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn get_user_valid_id_returns_user() {
        // Situation - user exists
        let repo = MockRepository::with_user(User::new("1", "test@example.com"));

        // Expected - returns the user
        let result = get_user(&repo, "1");
        assert!(result.is_ok());
        assert_eq!(result.unwrap().email, "test@example.com");
    }

    #[test]
    fn get_user_missing_id_returns_not_found() {
        // Situation - no user with given id
        let repo = MockRepository::empty();

        // Expected - returns NotFound error
        let result = get_user(&repo, "999");
        assert!(matches!(result, Err(AppError::NotFound(_))));
    }
}
```

## Formatting & Build

- `rustfmt` for formatting (`cargo fmt`)
- `clippy` for linting (`cargo clippy`)
- `cargo build` to build
- `cargo test` to run tests
