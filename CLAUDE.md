# CLAUDE.md

Instructions for Claude Code working in this repository. Read this fully before doing anything.

## What this project is

Registration and marketing site for a mass participation long distance walking event in Bulgaria (Ходом марш, in Latin hodommarch, first edition in Sofia, 10 km and 30 km). It is also a public portfolio project: the code is read by people who evaluate the owner's engineering, so clarity and small, well explained changes matter more than speed.

The full build plan and technology decisions are in docs/PLAN.md. The task backlog is in TASKS.md. Work only from TASKS.md.

## Stack (do not change without a decision record)

Next.js (App Router, TypeScript, strict), React, Tailwind CSS, shadcn/ui, next-intl (bg default, en second), PostgreSQL on Neon, Drizzle ORM with SQL migrations, Auth.js v5 (email magic link, database sessions, Drizzle adapter), Stripe Checkout plus webhook, Resend with React Email, Zod, react-hook-form, Vitest, Playwright, pnpm, ESLint, Prettier, GitHub Actions, Vercel.

## How work is done

One task from TASKS.md per branch, per pull request. Never combine tasks. If a task turns out to need something that is not in TASKS.md, stop and say so instead of adding it; the owner decides whether to add a task.

Before starting a task: read the task, read the files it names, run `pnpm install`, `pnpm lint`, `pnpm typecheck` and `pnpm test` to confirm the starting state is green. If it is not green, report that and stop.

Branch name: `task/<id>-<short-slug>`, for example `task/2.3-stripe-checkout-session`.

Commit messages: Conventional Commits with the task id as scope, one line, imperative, for example `feat(2.3): create Stripe Checkout session route`.

Pull request: title is the task title. Body has four sections: What (two or three sentences), Why (link the decision record if one applies), How to verify (exact commands or clicks), Notes for the owner (anything learned, any doubt, any follow up you did not do). Keep the diff under about 300 changed lines; if a task cannot fit, say so and propose a split.

Do not merge. The owner reviews and merges every PR.

After the PR is open, update TASKS.md in the same PR: mark the task `[x]` and add the PR number.

## Rules

Never commit secrets. Every secret goes in `.env.local` (gitignored) and is listed with a placeholder in `.env.example`. If a task needs a new secret, add the placeholder and tell the owner in the PR notes.

Never trust the browser for money or tickets. A ticket is created only from the Stripe webhook after signature verification. Success pages read state from the database.

Every route handler validates input with Zod. Every database write that can be retried (webhooks, emails) is idempotent.

Tests: add a Vitest unit test for any pure logic (pricing, capacity, ticket codes). Do not write tests for framework glue. The single Playwright end to end test lives in `e2e/register.spec.ts` and is extended, not duplicated.

Migrations: schema lives in `src/db/schema.ts`; every schema change ships with a generated SQL migration in `drizzle/` and is applied with `pnpm db:migrate`. Never edit an applied migration.

i18n: no user visible string in JSX without a translation key. Bulgarian text goes in `messages/bg.json`, English in `messages/en.json`. If you do not know the Bulgarian wording, put the English text under the bg key with a `TODO bg:` prefix and mention it in the PR.

Accessibility: forms have labels, buttons have text, colour contrast passes, the check in page works one handed on a phone.

Dependencies: prefer what is already installed. Adding a package needs one sentence of justification in the PR body. No UI kits beyond shadcn/ui.

Style: small components, server components by default, client components only where interaction needs them. No `any`. Files under about 200 lines; split when bigger.

## Decision records

Technology and design decisions live in `docs/decisions/NNN-title.md`, each with four headings: Context, Decision, Alternatives considered, Consequences. Short, half a page. When a task says "write decision record", create the next number. When you deviate from an existing record, do not; open the question in the PR notes instead.

## Explanation on every PR

The owner is using this project to learn every part of the stack, from repo setup to deployment. Every PR body gets a section called Explanation that walks through what was done and why, in plain language, as if explaining to a colleague who will maintain it: what each new file is for, what each new config option does, what would happen without it, and what to read next if they want to go deeper. Keep it concrete, refer to file names and lines. Tasks marked `[learn]` are the ones where the explanation must go deepest, especially auth: what is stored, where, what is signed, what expires when, and what would break if a step were skipped.

## Environments and deployment

Three environments. Local: the developer's machine, `.env.local`, a personal Neon branch. Staging: deployed automatically by GitHub Actions on every push to `main`, its own Vercel project and its own Neon branch, Stripe test mode, Resend test domain. Production: deployed only by the manual "Promote to production" workflow in GitHub Actions, which needs the owner's approval in the `production` GitHub Environment, its own Vercel project, the production Neon branch, Stripe live mode.

Vercel's own Git integration is disabled for production; all deploys go through GitHub Actions with the Vercel CLI so that the promote step is a reviewed, manual action in GitHub. Preview deployments for pull requests are also built by Actions and their URL is posted as a PR comment.

Database migrations run in the deploy workflow before the app is deployed, against the environment's own database. A migration that cannot run forward safely (drops a column in use) is done in two PRs: first stop using it, then drop it.

## Code standards

The repo must look the same no matter who wrote the code. Enforced by tooling, not by memory: `.editorconfig`; Prettier as the single formatter, run on save and in pre commit; ESLint with typescript-eslint strict and type checked rules, Next.js rules, import ordering, no unused variables, no floating promises; Husky plus lint-staged so a commit cannot contain unformatted or lint failing files; Conventional Commits checked by commitlint (`feat:`, `fix:`, `chore:`, `docs:`, `test:`, `ci:` with the task id in the scope, for example `feat(3.7): stripe webhook`); CI runs the same checks as pre commit, so a bypassed hook is caught on the PR. `pnpm check` runs everything locally in one go.

## Commands

`pnpm dev`, `pnpm build`, `pnpm lint`, `pnpm typecheck`, `pnpm format` and `pnpm format:check`, `pnpm test`, `pnpm test:e2e`, `pnpm check` (lint, typecheck, format check, test), `pnpm db:generate`, `pnpm db:migrate`, `pnpm db:seed`, `pnpm db:studio`.

## When unsure

Ask in the PR notes or stop and ask before the PR. A short question beats a wrong assumption. Do not invent event details (dates, prices, texts); use obvious placeholders and flag them.
