# Keep agent context lean

Everything in `CLAUDE.md` is read on every task and costs attention every time. So it only points to pages, and the pages hold the detail.

- `CLAUDE.md` has at most 25 lines. A line belongs there only if almost every task needs it. `./validate.sh` will check the size ([#10](https://github.com/petyaferreira/hodommarch/issues/10)).
- An agent opens the map, then a folder's `index.md`, then the one page the task needs. Each index says when to open each page.
- A rule is written in one place. Other pages link to it.
- A rule that only lives in chat or in one machine's agent memory is lost to the next agent. Move it into the repo.
- A PR that changes behaviour also updates the page that describes it.
