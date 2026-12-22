# Keep agent context lean

Agents load guidance on demand. Keep the entry map tiny, put detail one hop away in focused pages, and do not repeat a rule in several files.

- `CLAUDE.md` is a map, not an encyclopedia. Every agent reads it on every task, so a line belongs there only if almost every task needs it. Limit: 25 lines. `./validate.sh` will check it (task 0.7).
- An agent opens the map, then a folder's `index.md`, then only the page the task needs. Each index says when to open each page.
- One rule, one place. Link to it instead of copying it.
- A rule that only lives in chat or in one machine's agent memory does not exist for the next agent. Move it into the repo.
- When behaviour changes, update the page that owns it in the same PR.
