---
paths:
  - "*.py"
---

# Python Rules
* Function names should have a verb. Prefer `get_foo` or `build_foo` to `foo` or `_foo`.
  Properties don't need a verb.
* Do not use `tuple`s to pack multiple values into type signatures unless it is clear from the type signature alone what those values represent.
  `dataclass`es are often preferable because the field names improve readability.
  E.g. `get_value_and_ancestor -> tuple[Any, Ancestor]` is clear but `get_log_records -> tuple[str, str, bool]` is not.
