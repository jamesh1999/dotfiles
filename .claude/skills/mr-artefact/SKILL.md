---
name: mr-artefact
description: |
  Create a Claude Artefact to help a reviewer quickly understand a merge request.
  Use when the user asks for an MR artefact, a review artefact or a merge request summary page.
---

# Purpose

The artefact is for the reviewer of a merge request (MR).
The goal is to maximise their understanding in the shortest amount of time.
Therefore, it must be clear from one top-to-bottom reading while also being concise.

# Steps

## 1. Find the scope

Unless your instructions include a target for review,
the scope is the branch's commits since the merge base with `main`:

```shell
git diff "$(git merge-base HEAD main)" HEAD
```

Changes that are not committed are out of scope, because the user may never commit them.
If the branch has no commits since the merge base,
stop and tell the user to commit their changes first.

## 2. Read the design system

Read the organisation's default design. The page and its diagrams MUST follow it.

## 3. Plan the sections

Choose only the key changes, and order them to read from top to bottom.
Use a diagram where it explains faster than text, such as for control flow,
calls between services or a data model.
Tests and documentation are only a subject when the MR is about them.

There MUST be at most 5 sections. Two optional sections are allowed:

* A "How it was tested" section has one or two sentences.
* A "Surprising behaviour" section lists where the change differs from what a reviewer would expect.

The artefact MUST NOT mention work left out of the MR, because other tickets track that work.

## 4. Write the page

Follow [template.md](template.md).

* The ticket comes from the MR title or the branch name, so `feature/mat-92-…` gives `MAT-92`.
  Without a ticket, leave out the ticket and its link.
* The title links to `https://linear.app/generative/issue/<TICKET>`.
* The SHA comes from `git rev-parse --short HEAD`.
* The changelog section shows the MR's changelog fragments rendered as HTML, not as raw Markdown.

## 5. Check, then publish

Have a subagent with a fresh context check the page against the diff.
Give it the page and the diff command, not your plan,
so that the check does not repeat your assumptions.
Every name, path, setting and value on the page MUST appear in the code as written,
and every diagram MUST match what the code does.
Fix any issues it identifies then publish.

# Rules

* The page SHOULD be short, because a long page slows the review down.
* The page MUST NOT show diff stats unless the MR is only a simplification,
  because GitLab already shows them.
* The page SHOULD use diagrams rather than text where it can as these are quicker to understand.
* The page MUST use the project's own terms, not terms or decisions from your session,
  which the reviewer doesn't know.
