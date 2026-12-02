---
name: start-ticket
description: |
  Starts work on a linear ticket. Use this whenever the user instructs you to work on one.
  They have names of the format [A-C]*-[0-9]*
---

# Instructions

## 1. Inspect the ticket

Use the Linear MCP tool to query the ticket in question, taking note of the description and, to a lesser extent, the comments beneath it.

## 2. Create a worktree
Run the following command to create a clean worktree for the ticket to be implemented in on the branch suggested by Linear.

```shell
git worktree add ../{{service-name}}.{{ticket-number}} -B {{branch-name}}
```

## 3. Clarify the work
Ask the user any questions you have regarding the implementation. Even if you don't have any, you should give the user an opportunity to have their say in case the ticket description is insufficient.

## 4. Initial draft
Begin work on the ticket given what you know at this stage. Only modify files in the newly-added worktree.
