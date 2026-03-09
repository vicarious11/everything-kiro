---
inclusion: fileMatch
fileMatchPattern: ["**/*.ts", "**/*.tsx", "**/tsconfig.*.json"]
---
# TypeScript Standards

## Style & Tooling
- Strict mode enabled (`"strict": true` in tsconfig)
- ESLint + Prettier for linting and formatting
- Prefer `interface` over `type` for object shapes
- Use `const` by default, `let` only when reassignment is needed, never `var`

## Immutability
```typescript
// Use spread for objects
const updated = { ...user, verified: true };

// Use map/filter for arrays (never mutate)
const active = users.filter(u => u.active);
const names = users.map(u => u.name);

// Use Readonly<T> for function params
function process(items: readonly Item[]): Result { }
```

## Patterns
- Use discriminated unions for state machines
- Use `unknown` over `any` — narrow with type guards
- Use `satisfies` for type-safe object literals
- Use barrel exports (`index.ts`) sparingly — they hurt tree-shaking
- Prefer early returns over deep nesting

## Error Handling
```typescript
// Use Result pattern for expected failures
type Result<T, E = Error> = { ok: true; value: T } | { ok: false; error: E };

// Or throw with custom error classes
class NotFoundError extends Error {
  constructor(entity: string, id: string) {
    super(`${entity} not found: ${id}`);
    this.name = "NotFoundError";
  }
}
```

## React/Next.js (when applicable)
- Complete dependency arrays in `useEffect`/`useMemo`/`useCallback`
- No state updates in render
- Use stable keys in lists (not array index)
- Handle loading/error states for all data fetching
- Respect client/server component boundaries
