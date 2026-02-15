# Kotlin Rules

## Core Principles

- **Data classes** for DTOs and value objects
- **Sealed classes/interfaces** for result types and state modeling
- **Null safety** - Avoid `!!`; prefer `?.`, `?:`, `let`, `requireNotNull`
- **Immutability** - Prefer `val` over `var`, immutable collections

## Naming

| Element | Convention | Example |
|---------|------------|---------|
| Classes | PascalCase | `UserService` |
| Functions | camelCase | `getUser` |
| Constants | UPPER_SNAKE_CASE | `MAX_RETRIES` |
| Packages | lowercase | `com.example.user` |

## Patterns

### Data Classes & Sealed Types
```kotlin
data class User(val id: String, val email: String, val name: String)

sealed class Result<out T> {
    data class Success<T>(val data: T) : Result<T>()
    data class Failure(val error: Throwable) : Result<Nothing>()
}
```

### Null Safety
```kotlin
// Prefer
val name = user?.name ?: "Unknown"
user?.let { sendEmail(it.email) }

// Avoid
val name = user!!.name
```

### Coroutines
```kotlin
suspend fun fetchUser(id: String): User {
    return withContext(Dispatchers.IO) {
        repository.findById(id)
    }
}

fun observeUsers(): Flow<List<User>> = flow {
    emit(repository.findAll())
}
```

## Testing

JUnit 5 + MockK:
```kotlin
class UserServiceTest {
    private val repository = mockk<UserRepository>()
    private val service = UserService(repository)

    @Test
    fun `getUser with valid id returns user`() {
        // Situation - user exists in repository
        every { repository.findById("1") } returns User("1", "test@example.com", "Test")

        // Expected - service returns the user
        val user = service.getUser("1")
        assertEquals("test@example.com", user.email)
    }
}
```

## Formatting & Build

- 4 spaces indentation
- `ktlint` for formatting
- `./gradlew build` to build
- `./gradlew test` to run tests
