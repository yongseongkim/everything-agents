# Go Rules

## Error Handling

Always handle errors explicitly:

```go
// Good
result, err := doSomething()
if err != nil {
    return fmt.Errorf("doSomething failed: %w", err)
}

// Bad - ignoring error
result, _ := doSomething()
```

### Custom Errors
```go
var (
    ErrNotFound     = errors.New("not found")
    ErrUnauthorized = errors.New("unauthorized")
)

type ValidationError struct {
    Field   string
    Message string
}

func (e *ValidationError) Error() string {
    return fmt.Sprintf("validation error on %s: %s", e.Field, e.Message)
}
```

### Error Wrapping
```go
func getUser(id string) (*User, error) {
    user, err := db.FindUser(id)
    if err != nil {
        return nil, fmt.Errorf("getUser(%s): %w", id, err)
    }
    return user, nil
}

// Checking wrapped errors
if errors.Is(err, ErrNotFound) {
    // handle not found
}
```

## Naming Conventions

| Element | Convention | Example |
|---------|------------|---------|
| Package | lowercase, short | `user`, `httputil` |
| Exported | PascalCase | `UserService` |
| Unexported | camelCase | `internalHelper` |
| Interfaces | -er suffix | `Reader`, `Writer` |
| Constants | PascalCase or camelCase | `MaxRetries` |

## Project Structure

```
project/
├── cmd/
│   └── server/
│       └── main.go
├── internal/
│   ├── handler/
│   ├── service/
│   ├── repository/
│   └── model/
├── pkg/
│   └── shared-lib/
├── go.mod
├── go.sum
└── README.md
```

## Interfaces

Define interfaces where they're used, not where implemented:

```go
// In the consumer package
type UserRepository interface {
    Get(id string) (*User, error)
    Save(user *User) error
}

type UserService struct {
    repo UserRepository
}

func NewUserService(repo UserRepository) *UserService {
    return &UserService{repo: repo}
}
```

## Testing

```go
func TestUserService_CreateUser(t *testing.T) {
    tests := []struct {
        name    string
        input   CreateUserInput
        want    *User
        wantErr error
    }{
        {
            name:  "valid user",
            input: CreateUserInput{Email: "test@example.com"},
            want:  &User{Email: "test@example.com"},
        },
        {
            name:    "empty email",
            input:   CreateUserInput{Email: ""},
            wantErr: ErrInvalidEmail,
        },
    }

    for _, tt := range tests {
        t.Run(tt.name, func(t *testing.T) {
            svc := NewUserService(mockRepo)
            got, err := svc.Create(tt.input)

            if !errors.Is(err, tt.wantErr) {
                t.Errorf("got error %v, want %v", err, tt.wantErr)
            }
            if tt.want != nil && got.Email != tt.want.Email {
                t.Errorf("got %v, want %v", got, tt.want)
            }
        })
    }
}
```

## Concurrency

```go
// Goroutine with error handling
func processItems(items []Item) error {
    g, ctx := errgroup.WithContext(context.Background())

    for _, item := range items {
        item := item // capture loop variable
        g.Go(func() error {
            return process(ctx, item)
        })
    }

    return g.Wait()
}

// Channel patterns
func generator(nums ...int) <-chan int {
    out := make(chan int)
    go func() {
        defer close(out)
        for _, n := range nums {
            out <- n
        }
    }()
    return out
}
```

## HTTP Handlers

```go
func (h *Handler) GetUser(w http.ResponseWriter, r *http.Request) {
    id := chi.URLParam(r, "id")
    if id == "" {
        http.Error(w, "missing id", http.StatusBadRequest)
        return
    }

    user, err := h.service.GetUser(r.Context(), id)
    if errors.Is(err, ErrNotFound) {
        http.Error(w, "user not found", http.StatusNotFound)
        return
    }
    if err != nil {
        http.Error(w, "internal error", http.StatusInternalServerError)
        return
    }

    w.Header().Set("Content-Type", "application/json")
    json.NewEncoder(w).Encode(user)
}
```

## Commands

```bash
# Format
go fmt ./...

# Vet
go vet ./...

# Test
go test ./... -v

# Test with coverage
go test ./... -cover -coverprofile=coverage.out
go tool cover -html=coverage.out

# Build
go build -o bin/server ./cmd/server

# Lint (with golangci-lint)
golangci-lint run
```
