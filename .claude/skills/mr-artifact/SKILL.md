---
name: mr-artifact
description: |
  Create a Claude Artifact to help a reviewer quickly understand a merge request.
  Use when the user asks you to create or update an MR artifact,
  a review artifact or a merge request summary page.
---


# MR Artifact

The artifact is for the reviewer of a merge request (MR).
Assume they are a technical individual who is familiar with the state of the repository
before the changes merge.
The goal is to maximise their understanding of the changes
(their implementation and the consequences of merging them) in the shortest amount of time.
Therefore, it must be clear from one top-to-bottom reading while also being concise.

## Steps

### 1. Find the scope

Unless the user names a different branch or commit range,
the scope is the current branch's commits since the merge base with `origin/main`.

Changes that are not committed are out of scope, because the user may never commit them.
If the branch has no commits since the merge base,
stop and tell the user to commit their changes first.

### 2. Read the design system

Read the organisation's default design system. The page and its diagrams MUST follow it.

### 3. Plan the sections

Choose only the key changes, and order them to read from top to bottom.
Use a diagram where it explains faster than text, such as for control flow,
calls between services or a data model.
Tests and documentation are only a subject when the MR is about them.

### 4. Write the page

Follow [references/template.md](references/template.md).

### 5. Check, then publish

Have a subagent with a fresh context check the page against the diff.
Give it the page and the diff command used for step 1, not your plan,
so that the check does not repeat your assumptions.
Every name, path, setting and value on the page MUST appear in the code as written,
and every diagram MUST match what the code does.
Fix any issues it identifies then publish.

When you give the user the link:

* Remind them, **in bold**, to enable organisation-wide access to the artifact,
  because it is private by default.
* Ask them for the ticket number or the MR if you could not find it,
  so that you can update the page to link to it.

## Rules

* The page SHOULD be short, because a long page slows the review down.
* The page MUST NOT show diff stats unless the MR is only a simplification,
  because GitLab already shows them.
* The page SHOULD use diagrams rather than text where it can as these are quicker to understand.
* The page MUST use the project's own terms, not terms or decisions from your session,
  which the reviewer doesn't know.
* The page MUST NOT mention work left out of the MR, because other tickets track that work.
* The page MUST NOT include the changelog, because the diff already includes it.
