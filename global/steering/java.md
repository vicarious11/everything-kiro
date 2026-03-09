---
inclusion: fileMatch
fileMatchPattern: ["**/*.java", "**/pom.xml", "**/build.gradle"]
---
# Java Standards

## Style
- Follow Google Java Style Guide
- Use `final` by default for variables and parameters
- Prefer records for DTOs (Java 16+)
- Use `Optional` for nullable return types, never for parameters
- Use streams for collection transformations

## Immutability
```java
// Use records (immutable by default)
public record User(String name, String email) {}

// Use List.of(), Map.of() for immutable collections
var users = List.of(user1, user2);

// Use .toUnmodifiableList() from streams
var names = users.stream().map(User::name).toList();
```

## Error Handling
- Use specific exceptions, not generic `Exception`
- Never catch `Throwable` or `Error`
- Use try-with-resources for `AutoCloseable`
- Don't use exceptions for flow control

## Testing
- Framework: JUnit 5 + Mockito
- Use `@Nested` for test organization
- Use `@ParameterizedTest` for data-driven tests
- Use Testcontainers for integration tests
- Coverage: JaCoCo with 80% minimum

## Spring Boot (when applicable)
- Use constructor injection (not `@Autowired` on fields)
- Use `@Transactional` at service layer
- Use `select_related` equivalent: `JOIN FETCH` in JPQL
- Validate request DTOs with `@Valid`
