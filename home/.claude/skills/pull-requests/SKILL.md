---
name: pull-requests
description: The user's rules for pull request titles and descriptions. Use before opening a pull request, and before writing or rewriting a pull request's title or description, in any repo.
---

# Pull requests

Read `~/.claude/voice.md` before writing. It has the style and examples. This file only has the structure.

## House rules come first

Before writing, look for a pull request template, a contributing guide and agent instructions in the repo. If there are none, look at a few recently merged pull requests by other people.

- They decide the structure: sections, title format, labels, checklists. Fill in every section that applies, even where this file says otherwise.
- My voice still goes in the free text, unless they ask for a different tone. Skip the greeting if it doesn't fit the template.
- Never tick a checklist item that wasn't done.

## Title

What changes, lowercase, with a conventional commit prefix and a period at the end: `fix(scope): what changes.`

## Description

One to three sentences for most. A small fix can be just 1 and 2.

1. Greeting, on its own line.
2. `closes #123.`, on its own line, if there's an issue.
3. What it does, in one sentence. If the problem isn't obvious, the problem goes first.
4. Only what a reviewer can't see in the diff: why, breaking changes, what's missing or left for later.

- Bullets only for a few separate changes, with the code name first.
- For an API change, a short code example or a `diff` block.
- No headings, bold labels, "Summary" or "Test plan" sections, or lists of every file or check.
