---
name: artifacts
description: The user's rules for artifacts - structure, code permalinks, formatted and highlighted code blocks, diagrams, how to report findings, and how to deliver the link. Use before creating, updating or restyling any artifact (report, audit, review, proposal, explainer, doc), and when the user asks a question about the content of an existing artifact.
---

# Artifacts

Read `~/.claude/voice.md` before writing. It has the style.

## Structure

- Every finding or proposed change opens with a TL;DR paragraph: what it is and why it matters, in simple human words, before any detail or code. No jargon or identifiers in it unless unavoidable.
- Define terms that are specific to the company or codebase up front. General engineering terms don't need it.

## Questions about an artifact

I use artifacts to learn. When I ask about something in one, answer in chat and add the answer to the artifact in the same turn. Don't offer it or wait to be asked. Put it next to the thing it explains.

## Code

### References

Every code reference is a GitHub permalink on the name itself: `blob/<full commit SHA>/<path>#L<line>`. Never a bare `file.ts:123`, never a branch link. Check that the line holds what the text says.

If the code isn't on the main branch, put its status right after the backticked name, at the first mention in each section: `parseConfig` (unpushed). Others are (uncommitted), (unmerged, #12), (deleted) and (proposed). Link it only if the commit is on GitHub.

### Blocks

Every code block in a page is formatted and syntax highlighted when the page is built. Never with a script in the page. In artifacts written in Markdown, put a language tag on every fenced code block instead.

**Format** with the formatter and config of the repo the code is for. If it has none, leave the code as written.

- Read the result. A formatter can change what a fragment means.
- Code quoted from a repo with line numbers is only highlighted, never reformatted.

**Highlight** with Shiki. Write the page generator in a temporary folder, install there, and run it with Node:

```bash
npm install --save-exact shiki@4.8.3
```

```js
import { codeToHtml } from 'shiki'

const html = await codeToHtml(code, {
  lang: 'typescript',
  themes: { light: 'github-light', dark: 'github-dark' },
  defaultColor: 'light-dark()', // follows the page's `color-scheme`, no extra CSS.
})
```

## Component names and diagrams

- Managed components carry the vendor in the name, in prose and in diagrams: "Google Cloud Storage", not "the bucket". Check the infra code for the real service first.
- In sequence diagrams, order participants left to right by when each first takes part, and number the arrows.

## Reporting findings

A ticket or an assignee is not a fix. Tickets go stale and get deprioritized, sometimes by mistake. Never drop or down-rank a finding because of one.

For each matching ticket, show its status, assignee, age, last activity by a person (automated updates don't count) and the real PR state. Check whether the code is still on the main branch. State facts, no blame.

## Delivery

- Never open an artifact in the browser on your own. Ask first. This overrides tool guidance that says to open it right away.
- On a work machine (`profiles status -type enrollment` says `MDM enrollment: Yes`), DM me the link on Slack with a one-line description. Only me, unless I ask. Use the Slack connector to get my user ID.
