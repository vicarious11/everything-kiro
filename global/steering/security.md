---
inclusion: always
---
# Security Standards

## Mandatory Checks Before Any Commit

- [ ] No hardcoded secrets (API keys, passwords, tokens)
- [ ] All user inputs validated
- [ ] SQL injection prevention (parameterized queries)
- [ ] XSS prevention (sanitized output)
- [ ] CSRF protection enabled
- [ ] Authentication/authorization verified on all protected routes
- [ ] Rate limiting on public endpoints
- [ ] Error messages don't leak internal details

## Secret Management

- NEVER hardcode secrets in source code
- ALWAYS use environment variables or a secret manager
- Validate required secrets at startup (fail fast if missing)
- Rotate any secrets that may have been exposed
- Add `.env` to `.gitignore`

## Critical Patterns to Flag

| Pattern | Severity | Fix |
|---------|----------|-----|
| Hardcoded API keys/passwords | CRITICAL | Environment variables |
| String-concatenated SQL | CRITICAL | Parameterized queries |
| `eval()`/`exec()` on user input | CRITICAL | Never use on untrusted data |
| Shell commands with user input | CRITICAL | Use safe APIs (subprocess with list) |
| Unescaped user content in HTML | HIGH | Sanitize or use framework auto-escaping |
| No auth on protected route | CRITICAL | Add auth middleware |
| Logging passwords/tokens/PII | MEDIUM | Sanitize log output |
| CORS wildcard (`*`) in production | HIGH | Whitelist allowed origins |

## If a Security Issue is Found

1. STOP current work immediately
2. Document the vulnerability with file path and severity
3. Fix CRITICAL issues before continuing
4. Rotate any exposed secrets
5. Search entire codebase for similar issues
