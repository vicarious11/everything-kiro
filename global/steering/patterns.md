---
inclusion: always
---
# Design Patterns

## Repository Pattern

Encapsulate data access behind a consistent interface:
- Standard operations: findAll, findById, create, update, delete
- Business logic depends on abstract interface, not storage mechanism
- Enables swapping data sources and simplifies testing with mocks

## API Response Format

Consistent envelope for all API responses:
- Success/status indicator
- Data payload (nullable on error)
- Error message field (nullable on success)
- Metadata for paginated responses (total, page, limit)

## Research Before Building

When implementing new functionality:
1. Search for existing libraries, packages, and open-source implementations
2. Evaluate: security, maintenance activity, license, fit
3. Prefer battle-tested solutions over hand-rolled code
4. If building custom, model after proven patterns

## Architecture Principles

1. **Single Responsibility** — each module/class does one thing
2. **Dependency Inversion** — depend on abstractions, not concretions
3. **Interface Segregation** — small, focused interfaces over large ones
4. **Open/Closed** — extend behavior without modifying existing code
5. **Don't Repeat Yourself** — but only extract after 3+ repetitions

## Anti-Patterns to Avoid

- God Object (one class does everything)
- Big Ball of Mud (no clear structure)
- Premature Optimization (optimize after measuring)
- Golden Hammer (same tool for every problem)
- Tight Coupling (components too dependent on each other)
