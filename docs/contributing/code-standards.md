# Code standards

## Checks

The goal is one command, `./validate.sh`, that CI runs too ([decision 0003](../decisions/0003-one-check-validate-sh.md)). Task 0.7 in [TASKS.md](../../TASKS.md) creates it. Until then run the scripts that exist in `package.json`: `pnpm lint`, `pnpm typecheck`, `pnpm format:check`, `pnpm test`.

## Code

- Small components. Server components by default, client components only where interaction needs them.
- TypeScript strict, no `any`. Files under about 200 lines; split when bigger.
- Every route handler validates its input with Zod.
- Every write that can be retried (webhooks, emails) is idempotent: running it twice changes nothing the second time.
- Prefer what is already installed. A new package needs one sentence of justification in the PR. No UI kit besides shadcn/ui.
- The stack in [PLAN.md](../PLAN.md) changes only with a decision record.

## Secrets

Secrets go in `.env.local`, which git ignores, with a placeholder in `.env.example`. If a change needs a new secret, add the placeholder and tell Petya in the PR.

## Tests

- What deserves a test: [test-behaviour.md](../principles/test-behaviour.md).
- Vitest for pure logic: pricing, capacity, ticket codes.
- One Playwright test for the registration flow, `e2e/register.spec.ts`. Extend it, do not copy it.

## Translations

- No visible text in JSX without a translation key. Bulgarian in `messages/bg.json` (the default), English in `messages/en.json`.
- If you are not sure of the Bulgarian wording, put the English text under the `bg` key with the prefix `TODO bg:` and say so in the PR. Petya writes the Bulgarian.

## Accessibility

Forms have labels, buttons have text, colour contrast passes, and the check in page works with one hand on a phone.

## Commits

[Conventional Commits](https://www.conventionalcommits.org) with the issue number as scope, one line, imperative: `feat(12): add Stripe webhook`. While work still comes from TASKS.md, use the task id: `feat(0.1): initialise Next.js app`.
