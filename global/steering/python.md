---
inclusion: fileMatch
fileMatchPattern: ["**/*.py", "**/*.pyi"]
---
# Python Standards

## Style & Tooling
- Follow PEP 8 conventions
- Type annotations on ALL function signatures
- Use `ruff` for linting, `black` for formatting, `isort` for imports
- Run `bandit -r src/` for security scanning
- Run `mypy .` for type checking

## Immutability
```python
from dataclasses import dataclass
from typing import NamedTuple

@dataclass(frozen=True)
class User:
    name: str
    email: str

class Point(NamedTuple):
    x: float
    y: float
```

## Patterns
- Use `Protocol` for duck-typed interfaces
- Use `@dataclass` or `NamedTuple` for DTOs
- Use context managers (`with`) for resource management
- Use generators for lazy evaluation
- Use list comprehensions over C-style loops
- Use `isinstance()` not `type() ==`
- Use `Enum` not magic numbers

## Testing
- Framework: `pytest`
- Coverage: `pytest --cov=src --cov-report=term-missing`
- Use `pytest.mark` for categorization (`@unit`, `@integration`)

## Common Mistakes
- No bare `except:` — catch specific exceptions
- No mutable default args: `def f(x=[])` → `def f(x=None)`
- Use `is None` not `== None`
- Don't shadow builtins (`list`, `dict`, `str`, `type`)
- Use `"".join()` not `+` concatenation in loops
- Use `logging` not `print()` for output
- Use `os.environ["KEY"]` for secrets (raises KeyError if missing)
