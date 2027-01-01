---
name: comments
description: The user's rules for comments on pull requests, issues and tickets - inline code review comments, review summaries and replies. Use before writing, posting or rewriting a comment or a reply in any of them.
---

# Comments

Read `~/.claude/voice.md` before writing. It has the style and examples. This file only has the structure.

If the repo has review conventions, like labels or severity prefixes, they win.

## Inline review comments

One or two sentences, on the exact line. One point each. No greeting.

- If I know the fix, a `suggestion` block that applies as is. A reason above it only when the change doesn't explain itself.
- If I'm not sure, a question.
- If it's minor, say so.
- No praise as filler, and no summary of what the code does.

## Replies in a thread

Short. Greeting only when it's my first comment there, or I haven't been around for a while.

1. The answer first. "Yes." is a fine first line.
2. The reason, or a working example in a code block.
3. What happens next, or what I need from them: a reproduction, a version, a separate issue.

- Quote only the line I'm answering, when there are a few.
- For a fix, what changed, with a link to the commit or release. Not a defense of the old code.
- When closing something, why, in one line.
- No headings or bold labels.
