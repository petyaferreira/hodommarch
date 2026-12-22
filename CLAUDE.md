# hodommarch

Registration and marketing site for Ходом марш, a long distance walking event in Bulgaria (first edition in Sofia, 10 km and 30 km). Next.js, TypeScript, PostgreSQL, Stripe, deployed on Vercel. Also a public portfolio project: clear code and small, well explained changes matter more than speed.

Never push to `main`, never force push, never merge. Petya reviews and merges every PR.

Never commit secrets. A ticket is created only from a verified Stripe webhook, never because the browser came back to a success page.

Do not invent event details (dates, prices, texts). Use an obvious placeholder and say so in the PR.

Every PR has an Explanation section: Petya uses this project to learn the stack ([what goes in it](docs/contributing/pull-requests.md#explanation)).

This file is a map, not the docs. Open the page the task needs:

- What to work on, and how issues work: [docs/contributing/tasks-and-issues.md](docs/contributing/tasks-and-issues.md)
- How we work (PRs, code standards, talking Petya through steps): [docs/contributing/](docs/contributing/index.md)
- How we build (cleanup, source of truth, failing loudly, one-way doors): [docs/principles/](docs/principles/index.md)
- Decisions already taken; check before proposing a change to the setup: [docs/decisions/](docs/decisions/index.md)
- The product, the stack and the data model: [docs/](docs/index.md)
