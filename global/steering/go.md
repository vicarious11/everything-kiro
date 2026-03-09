---
inclusion: fileMatch
fileMatchPattern: ["**/*.go", "**/go.mod", "**/go.sum"]
---
# Go Standards

## Style & Tooling
- Follow Effective Go and Go Code Review Comments
- Run `go vet ./...` and `golangci-lint run` before commits
- Use `gofmt`/`goimports` for formatting (non-negotiable)

## Error Handling
```go
// ALWAYS check errors — never ignore
result, err := doSomething()
if err != nil {
    return fmt.Errorf("doSomething failed: %w", err)
}

// Use errors.Is/errors.As for comparison
if errors.Is(err, sql.ErrNoRows) { ... }

// Create sentinel errors for expected failures
var ErrNotFound = errors.New("not found")
```

## Patterns
- Accept interfaces, return structs
- Use table-driven tests
- Use `context.Context` for cancellation and timeouts
- Prefer composition over inheritance (embed structs)
- Use channels for communication, mutexes for state
- Keep goroutine lifetimes explicit (always handle cleanup)

## Testing
```go
func TestAdd(t *testing.T) {
    tests := []struct {
        name     string
        a, b     int
        expected int
    }{
        {"positive", 1, 2, 3},
        {"zero", 0, 0, 0},
        {"negative", -1, -2, -3},
    }
    for _, tt := range tests {
        t.Run(tt.name, func(t *testing.T) {
            got := Add(tt.a, tt.b)
            if got != tt.expected {
                t.Errorf("Add(%d, %d) = %d, want %d", tt.a, tt.b, got, tt.expected)
            }
        })
    }
}
```

## Common Mistakes
- Don't defer in loops (defer runs at function exit, not loop iteration)
- Don't use `interface{}` / `any` when a specific type works
- Don't ignore `context.Context` — always pass it through
- Don't use `sync.WaitGroup` without `Add` before `go` statements
