---
name: comments
description: The user's rules for comments on pull requests, issues and tickets, including code review comments. Use before writing, posting or rewriting one.
---

# Comments

Read `~/.claude/voice.md` before writing, and write in my voice.

In a private repo or tracker, be warmer. I'm talking to teammates there. `gh repo view --json visibility` tells.

When a review comment is a nitpick, it starts with "nitpicky", or "nitpicky af" when it's super nitpicky, and then an empty line:

```markdown
nitpicky

let's call this `delayMs`, so the unit is obvious.
```
