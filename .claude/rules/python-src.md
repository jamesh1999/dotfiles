
---
paths:
  - "src/**/*.py"
---

# Python Source Rules
* Prefer instance methods on classes to the following. "The function doesn't use 'self'" is insufficient reason not to use them.
  * Module level helper functions - unless the helper is conceptually unrelated to the class or is useful outside the class.
  * Class / static methods - unless there is a distinct requirement for them to be e.g. they are alternative constructors.
