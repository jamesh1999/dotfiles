Artifact layout
===============

The page is HTML in two layers:

* This template fixes the markup, the layout, and which design system token fills each role.
* The design system supplies every colour and font, through the `tokens.css` it generates.

The page MUST NOT contain a colour value, or a font family, of its own.
This way, a change to the design system reaches new artifacts without a change to this template.


Design system files
-------------------

The Artifact tool's `quickstart` action names the organisation's default design system.
Publish the page with these files copied from that design system,
as `files` entries of the form `{"artifact": "<design system url>", "path": "<its path>"}`:

| Published path  | The design system's path                                                |
|-----------------|-------------------------------------------------------------------------|
| `ds/tokens.css` | `project/tokens.css`                                                    |
| `ds/<file>`     | `project/<file>`, for each `type.fonts[].file` in `project/tokens.json` |

`tokens.css` loads its fonts from paths relative to itself, so each font keeps its path under `ds/`.


Roles
-----

The page follows the viewer's theme.
The light theme uses the design system's brand tokens,
and the dark theme uses its `ge-app-*` tokens, which colour the product app's dark surfaces.

| Role                                               | Variable      | Light                | Dark                |
|----------------------------------------------------|---------------|----------------------|---------------------|
| Page background, diagram boxes                     | `--bg`        | `--ge-bg`            | `--ge-app-bg`       |
| Text, diagram strokes                              | `--fg`        | `--ge-fg`            | `--ge-app-fg`       |
| Byline, table headings, `h3`, notes in diagrams    | `--muted`     | `--ge-fg-muted`      | `--ge-app-fg-muted` |
| Section rules, table heading rules                 | `--rule`      | `--ge-hairline`      | `--ge-app-fg`       |
| Table row rules, the border of a diagram           | `--rule-soft` | `--ge-hairline-soft` | `--ge-app-border`   |
| Links, focus rings, diagram boxes that the MR adds | `--accent`    | `--ge-indigo`        | `--ge-lime`         |
| Ticket and MR tags, numbered badges in diagrams    | `--mark`      | `--ge-lime`          | `--ge-lime`         |
| Text on `--mark`                                   | `--mark-ink`  | `--ge-black`         | `--ge-black`        |

Running text and headings use `--font-sans`, and code uses `--font-mono`.

If `tokens.css` lacks a token in this table, stop and tell the user. Never substitute a value.


Page
----

Copy [page.html](page.html) and replace each `{{…}}`. Use [page.css](page.css) as the stylesheet.

A page MAY add a `<style>` block with rules for elements which `page.css` does not style,
and those rules MUST only take their colours from the variables in [Roles](#roles).

* `{{MR}}` is the number of the open MR whose source branch is the current branch,
  and `{{MR_URL}}` is its web URL.
  Use the first of these that gives an MR:
  1. The MR that the user names.
  2. `glab mr list --source-branch "$(git branch --show-current)"`, if `glab` is installed and authenticated.
  3. A GitLab MCP server tool, if one is configured.

  Without an MR, leave out its link from the `<h1>` and its segment from the `<title>`.
* `{{TICKET}}` is the Linear ticket associated with the change.
  Use the first of these that gives a ticket:
  1. The ticket the user names.
  2. The MR title
  3. The branch name, so `feature/mat-92-…` gives `MAT-92`.

  Without a ticket, leave out its link from the `<h1>` and its segment from the `<title>`.
* `{{Title}}` is the MR title.
  Without an MR, write a title of a few words that states what the change does.
* `{{Summary}}` is one sentence of at most 20 words, which states what the MR changes.
  The sections give the reasons and the detail.
* `{{SHA}}` comes from `git rev-parse --short HEAD`.

A diagram is an inline `<svg>` inside `<div class="diagram" role="img" aria-label="…">`,
drawn only with the classes that `page.css` styles inside `.diagram svg`.
