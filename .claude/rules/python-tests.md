---
paths:
  - "tests/**/*.py"
---

# Python Testing Rules
* Avoid `pytest.usefixtures` because this breaks language server features. Prefer fixtures as arguments.
* Place module-level constants towards the top of the file.
* Search for fixtures/constants/helpers to reuse before implementing new ones.
* Use _some_ pop culture references in test data because this can be easier for a user to remember. It should not, however, be used for the names of code objects (fixtures, constants, etc).
* Extract assertion messages to avoid hitting the line limit. E.g.
  ```py
  # Do this
  msg = "A long message ..."
  assert ..., msg

  # Instead of this
  assert ..., (
      "A long message ..."
  )
  ```
* Avoid `monkeypatch` in favour of `unittest` `patch`.
