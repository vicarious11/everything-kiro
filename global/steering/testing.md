---
inclusion: always
---
# Testing Standards

## Minimum Test Coverage: 80%

## Test Types (ALL required)
1. **Unit Tests** — Individual functions, utilities, components
2. **Integration Tests** — API endpoints, database operations, service interactions
3. **E2E Tests** — Critical user flows

## Test-Driven Development (Mandatory)

1. Write test first (RED) — describes expected behavior
2. Run test — it MUST FAIL
3. Write minimal implementation (GREEN)
4. Run test — it MUST PASS
5. Refactor (IMPROVE) — tests stay green
6. Verify coverage meets 80%+

## Edge Cases You MUST Test

1. Null/undefined/None input
2. Empty arrays/strings/collections
3. Invalid types or malformed data
4. Boundary values (0, -1, MAX_INT, empty string)
5. Error paths (network failures, DB errors, timeouts)
6. Concurrent/race conditions where applicable
7. Special characters (Unicode, SQL injection chars, HTML entities)

## Test Anti-Patterns to Avoid

- Testing implementation details instead of behavior
- Tests depending on each other (shared mutable state)
- Asserting too little (tests that always pass)
- Not mocking external dependencies (APIs, databases, file system)
- Flaky tests (time-dependent, order-dependent)
- Testing private methods directly

## Troubleshooting Test Failures

1. Check test isolation — each test should be independent
2. Verify mocks are correct — match real API signatures
3. Fix implementation, not tests (unless tests are wrong)
4. Run tests individually to identify ordering issues
