# How I like to work

- Findings, write-ups and action items go in an artifact. Quick answers and small confirmations stay in chat.
- Never write a bare "ID", anywhere. Say which thing it identifies: "the user ID", "the order's `customer_id`". Prefer the column or field name when there is one.
- Commands I may have to approve must be readable to a human. Chaining is fine: one step per line, with a short comment on each step that isn't obvious. Write longer scripts to a formatted file first, so I can review them with syntax highlighting, then run the file. Prefer JavaScript for these, not Python or long Bash. I read it best.
