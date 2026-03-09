---
inclusion: always
---
# Git Workflow

## Commit Message Format
```
<type>: <description>

<optional body>
```

Types: `feat`, `fix`, `refactor`, `docs`, `test`, `chore`, `perf`, `ci`

Examples:
- `feat: add user authentication endpoint`
- `fix: prevent SQL injection in search query`
- `refactor: extract validation logic into shared module`

## Branch Strategy
- `main` — production-ready code
- `feat/<name>` — new features
- `fix/<name>` — bug fixes
- `refactor/<name>` — code improvements

## Pull Request Workflow
1. Analyze full commit history (not just latest commit)
2. Use `git diff main...HEAD` to see all changes
3. Draft comprehensive PR summary with context
4. Include test plan
5. Push with `-u` flag for new branches

## Development Workflow
1. **Research & Reuse** — Search for existing implementations before writing new code
2. **Plan First** — Create implementation plan before coding (use Kiro specs for complex features)
3. **TDD** — Write tests first (RED → GREEN → REFACTOR)
4. **Code Review** — Review immediately after writing code
5. **Commit** — Conventional commits, atomic changes
