---
globs:
  - "src/**/*.py"
---

# Python Source Rules
* Docstrings should begin with a verb and any `:param foo:` or `:raises BarError:` blocks should begin with a capital. E.g.
  ```py
  """
  Gets the thing

  :param x: Identifier of the thing
  :raises KeyError: If the thing is missing
  ```
* Prefer instance methods on classes to the following. "The function doesn't use 'self'" is insufficient reason not to use them.
  * Module level helper functions - unless the helper is conceptually unrelated to the class or is useful outside the class.
  * Class / static methods - unless there is a distinct requirement for them to be e.g. they are alternative constructors.
