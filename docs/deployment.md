# Environments and deployment

This is the target setup. The workflows do not exist yet; issues [#15](https://github.com/petyaferreira/hodommarch/issues/15), [#17](https://github.com/petyaferreira/hodommarch/issues/17) to [#20](https://github.com/petyaferreira/hodommarch/issues/20) and [#22](https://github.com/petyaferreira/hodommarch/issues/22) build them.

| Environment | Deployed | Database | Stripe |
|---|---|---|---|
| Local | `pnpm dev`, secrets in `.env.local` | Personal Neon branch | Test mode |
| Preview | By GitHub Actions for every PR, URL posted as a PR comment | A Neon branch per PR | Test mode |
| Staging | By GitHub Actions on every push to `main`, after the checks pass | Neon branch `staging` | Test mode |
| Production | By hand: the "Promote to production" workflow, approved by Petya | Neon branch `main` | Live mode |

Staging and production are two Vercel projects. Vercel's own Git integration is off, so every deploy goes through GitHub Actions with the Vercel CLI and production only changes when Petya promotes a commit.

## Database migrations

- The schema lives in `src/db/schema.ts`. Every schema change ships with a generated SQL migration in `drizzle/`, applied with `pnpm db:migrate`.
- Never edit a migration that has been applied.
- Migrations run in the deploy workflow before the app is deployed, against that environment's database.
- A migration that drops something in use is done in two PRs: first stop using it, then drop it.
