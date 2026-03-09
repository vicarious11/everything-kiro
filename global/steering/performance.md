---
inclusion: always
---
# Performance & Efficiency

## Code Efficiency
- Choose appropriate data structures (hash maps for lookups, arrays for iteration)
- Avoid O(n^2) when O(n log n) or O(n) is possible
- Use lazy evaluation and generators for large datasets
- Cache expensive computations
- Batch database queries (avoid N+1)

## Keep It Simple
- Avoid over-engineering — only build what's needed now
- Don't add features, refactor, or "improve" beyond what was asked
- Three similar lines of code is better than a premature abstraction
- Don't add error handling for scenarios that can't happen
- Don't design for hypothetical future requirements

## When Using Kiro Specs
- Use specs for complex multi-step features
- Use free-form chat (vibe) for quick prototyping and simple changes
- Don't over-plan simple tasks

## Build Troubleshooting
1. Read the error message carefully
2. Fix one error at a time (fixing one often resolves cascading errors)
3. Check dependencies and versions
4. Verify environment setup
