# Python Rules

## Type Hints

Always use type hints for function signatures and class attributes.

```python
from typing import Optional, List, Dict, Any
from collections.abc import Callable

def process_items(
    items: List[Dict[str, Any]],
    filter_fn: Optional[Callable[[Dict], bool]] = None
) -> List[Dict[str, Any]]:
    """Process and optionally filter items."""
    if filter_fn:
        items = [item for item in items if filter_fn(item)]
    return items
```

## Docstrings (Google Style)

```python
def calculate_total(
    items: List[Item],
    discount: float = 0.0
) -> float:
    """Calculate total price with optional discount.

    Args:
        items: List of items to calculate total for.
        discount: Discount percentage (0.0 to 1.0).

    Returns:
        Total price after discount.

    Raises:
        ValueError: If discount is not between 0 and 1.
    """
    if not 0 <= discount <= 1:
        raise ValueError("Discount must be between 0 and 1")
    subtotal = sum(item.price for item in items)
    return subtotal * (1 - discount)
```

## Project Structure

```
project/
├── src/
│   └── package_name/
│       ├── __init__.py
│       ├── models/
│       ├── services/
│       ├── api/
│       └── utils/
├── tests/
│   ├── conftest.py
│   ├── test_models/
│   ├── test_services/
│   └── test_api/
├── pyproject.toml
└── README.md
```

## Testing with pytest

```python
import pytest
from package_name.services import UserService

class TestUserService:
    @pytest.fixture
    def user_service(self, db_session):
        return UserService(db_session)

    def test_create_user_success(self, user_service):
        user = user_service.create(email="test@example.com")
        assert user.id is not None
        assert user.email == "test@example.com"

    def test_create_user_duplicate_email_raises(self, user_service):
        user_service.create(email="test@example.com")
        with pytest.raises(DuplicateEmailError):
            user_service.create(email="test@example.com")

    @pytest.mark.parametrize("email,expected", [
        ("valid@example.com", True),
        ("invalid", False),
        ("", False),
    ])
    def test_validate_email(self, user_service, email, expected):
        assert user_service.validate_email(email) == expected
```

## Async Patterns

```python
import asyncio
from typing import List

async def fetch_all(urls: List[str]) -> List[dict]:
    """Fetch multiple URLs concurrently."""
    async with aiohttp.ClientSession() as session:
        tasks = [fetch_one(session, url) for url in urls]
        return await asyncio.gather(*tasks)

async def fetch_one(session: aiohttp.ClientSession, url: str) -> dict:
    async with session.get(url) as response:
        return await response.json()
```

## Error Handling

```python
from dataclasses import dataclass

@dataclass
class Result[T]:
    value: T | None = None
    error: str | None = None

    @property
    def is_ok(self) -> bool:
        return self.error is None

def safe_parse(data: str) -> Result[dict]:
    try:
        return Result(value=json.loads(data))
    except json.JSONDecodeError as e:
        return Result(error=f"Invalid JSON: {e}")
```

## Linting & Formatting

```bash
# Format
ruff format src/ tests/

# Lint
ruff check src/ tests/

# Type check
mypy src/

# All checks
ruff format src/ tests/ && ruff check src/ tests/ && mypy src/
```

## Dependencies

Use `pyproject.toml` for dependency management:

```toml
[project]
dependencies = [
    "fastapi>=0.100.0",
    "pydantic>=2.0.0",
]

[project.optional-dependencies]
dev = [
    "pytest>=7.0.0",
    "pytest-cov>=4.0.0",
    "mypy>=1.0.0",
    "ruff>=0.1.0",
]
```

## Django/FastAPI Specifics

### FastAPI
```python
from fastapi import FastAPI, HTTPException, Depends
from pydantic import BaseModel

app = FastAPI()

class UserCreate(BaseModel):
    email: str
    name: str

@app.post("/users", response_model=User)
async def create_user(
    user_data: UserCreate,
    db: Session = Depends(get_db)
) -> User:
    return await UserService(db).create(user_data)
```

### Django
```python
from django.db import models

class User(models.Model):
    email = models.EmailField(unique=True)
    name = models.CharField(max_length=100)
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        ordering = ["-created_at"]
```
