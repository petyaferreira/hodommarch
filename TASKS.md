# TASKS.md

The starting backlog. Each task becomes a GitHub issue, then this file is deleted (docs/contributing/tasks-and-issues.md). One task equals one branch equals one pull request. Tasks marked `[learn]` get the deepest Explanation (docs/contributing/pull-requests.md).

Order: 0.1 to 0.7, 0.9, 0.17 (review bot), 2.1, 2.2, 0.11, 0.18 (landing page), 0.10, 0.12, 0.14, 0.15 (so the landing page can go live), then what is left of section 0, then sections 1 to 6 in order.

Task format: id, title, then Goal, Files, Done when.

## Section 0: repository, standards, CI and deployment

Every task here is explained in the PR as if to someone who has never set up a project from scratch. Owner does the clicks in Vercel, Neon and GitHub settings; Claude writes the files and the docs for those clicks.

- [ ] 0.1 Initialise Next.js app [learn]
  Goal: `pnpm create next-app` with TypeScript, App Router, Tailwind, ESLint, `src/` directory, import alias `@/*`. Pin Node version in `.nvmrc` and `package.json` engines. Add `typecheck` script (`tsc --noEmit`). Explain every generated file and folder.
  Files: whole repo, package.json, tsconfig.json, .nvmrc.
  Done when: `pnpm dev` shows the default page, `pnpm lint` and `pnpm typecheck` pass.

- [ ] 0.2 Formatting: EditorConfig and Prettier [learn]
  Goal: `.editorconfig` (2 spaces, LF, final newline, trim trailing whitespace, utf 8). Prettier with `prettier-plugin-tailwindcss`, config in `prettier.config.mjs`, `.prettierignore`. Scripts `format` and `format:check`. Run once over the repo. `.vscode/settings.json` and `.vscode/extensions.json` recommending Prettier, ESLint, EditorConfig, format on save, Prettier as default formatter.
  Files: .editorconfig, prettier.config.mjs, .prettierignore, .vscode/*, package.json.
  Done when: `pnpm format:check` passes, opening the repo in VS Code prompts for the extensions.

- [ ] 0.3 Linting: ESLint strict [learn]
  Goal: flat config `eslint.config.mjs` with typescript-eslint `strictTypeChecked` and `stylisticTypeChecked`, Next.js core web vitals rules, `eslint-plugin-import` (ordered, no cycles, no default export outside pages, layouts, routes and configs), `eslint-config-prettier` last so Prettier owns formatting. Rules to switch on explicitly and explain: no unused vars (with `_` prefix exception), no floating promises, consistent type imports, no explicit any. Fix everything it finds.
  Files: eslint.config.mjs, package.json.
  Done when: `pnpm lint` passes with zero warnings (`--max-warnings 0`).

- [ ] 0.4 Git hooks: Husky, lint-staged, commitlint [learn]
  Goal: Husky pre commit runs lint-staged (Prettier write and ESLint fix on staged files, typecheck on the whole project). commit-msg hook runs commitlint with the conventional config plus a custom rule for the scope described in docs/contributing/code-standards.md.
  Files: .husky/*, lint-staged config in package.json, commitlint.config.mjs.
  Done when: a commit with an unformatted file or a bad message is refused locally.

- [ ] 0.5 Unit tests: Vitest [learn]
  Goal: Vitest with `vitest.config.ts` using the Next.js path alias, jsdom for components, coverage with v8, scripts `test`, `test:watch`, `test:coverage`. One real test to start with: a `cn()` class name helper in `src/lib/utils.ts` and its test. Coverage threshold not enforced yet, reported only.
  Files: vitest.config.ts, src/lib/utils.ts, src/lib/utils.test.ts, package.json.
  Done when: `pnpm test` passes and prints coverage.

- [ ] 0.6 End to end tests: Playwright skeleton [learn]
  Goal: Playwright with `playwright.config.ts` that starts `pnpm dev` (or a built server in CI) as web server, one smoke test that opens `/` and checks the title. Script `test:e2e`. Browsers installed only in CI, documented for local.
  Files: playwright.config.ts, e2e/smoke.spec.ts, package.json.
  Done when: `pnpm test:e2e` passes locally.

- [ ] 0.7 `./validate.sh` and README
  Goal: `validate.sh` as docs/decisions/0003-one-check-validate-sh.md describes: lint, typecheck, format:check, test, build, Node version against `.nvmrc`, and `CLAUDE.md` at most 25 lines. Every check runs even after one fails, and the last line names the failed ones. Update the docs that say it does not exist yet. README.md: what the project is, stack, prerequisites (Node version, pnpm), first run, commands, link to docs/index.md and docs/contributing/index.md.
  Files: validate.sh, README.md, docs/contributing/code-standards.md.
  Done when: `./validate.sh` is green and a new person can get to `pnpm dev` from the README alone.

- [ ] 0.8 Decision records
  Goal: decision records for the stack, with the next free numbers in the format of docs/decisions/index.md: nextjs, vercel via github actions (not the vercel git integration), neon, drizzle, authjs magic link, stripe checkout, resend, eslint strict plus prettier, staging then manual promote. Reasons from docs/PLAN.md and docs/deployment.md.
  Files: docs/decisions/*.md.
  Done when: one record per choice, each about half a page, listed in the index.

- [ ] 0.9 CI workflow on pull requests [learn]
  Goal: `.github/workflows/ci.yml` on pull_request and on workflow_call (so the staging deploy in 0.14 can run the same checks): checkout, setup Node from `.nvmrc`, pnpm with store cache, install with frozen lockfile, `./validate.sh`, then a separate job for Playwright (install browsers, build, run e2e, upload the report as an artifact on failure). Concurrency group per branch so a new push cancels the old run. Explain each step and what the cache does.
  Files: .github/workflows/ci.yml.
  Done when: both jobs green on the PR; a deliberately broken lint rule on a test branch turns it red.

- [ ] 0.10 GitHub Environments (owner, documented)
  Goal: docs/GITHUB-SETUP.md with the exact clicks: create Environments `staging` (no reviewers) and `production` (required reviewer: owner, deployment branch `main` only). Owner performs it and confirms in the PR.
  Files: docs/GITHUB-SETUP.md.
  Done when: the two Environments exist. No branch protection (docs/decisions/0001-no-branch-protection.md).

- [ ] 0.11 Environment variables scaffold [learn]
  Goal: `.env.example` with placeholders for DATABASE_URL, AUTH_SECRET, AUTH_URL, RESEND_API_KEY, EMAIL_FROM, STRIPE_SECRET_KEY, STRIPE_WEBHOOK_SECRET, NEXT_PUBLIC_APP_URL, APP_ENV (local, staging, production). `src/lib/env.ts` validates with Zod at startup, exports a typed `env`. It requires only the variables the app already uses, at first NEXT_PUBLIC_APP_URL and APP_ENV; the task that first uses another one adds it here. `.env*.local` gitignored. Explain server versus `NEXT_PUBLIC_` variables.
  Files: .env.example, src/lib/env.ts, .gitignore.
  Done when: app fails fast with a clear message when a required variable is missing.

- [ ] 0.12 Vercel projects and Neon branches (owner, documented) [learn]
  Goal: docs/DEPLOY.md part 1: create two Vercel projects from the same repo, `hodommarch-staging` and `hodommarch-production`, with Git integration turned off (deployments come from Actions). Create a Neon project with branches `main` (production), `staging`, and how to make a personal dev branch. Which env vars go where. Create a Vercel token and note the org and project ids for Actions. Store as GitHub secrets: VERCEL_TOKEN, VERCEL_ORG_ID, VERCEL_PROJECT_ID_STAGING, VERCEL_PROJECT_ID_PRODUCTION, DATABASE_URL_STAGING, DATABASE_URL_PRODUCTION (in the matching Environments). Explain what a Vercel token and a Neon branch are.
  Files: docs/DEPLOY.md.
  Done when: owner confirms both projects and both branches exist and secrets are stored.

- [ ] 0.13 Preview deployments for pull requests [learn]
  Goal: `.github/workflows/preview.yml` on pull_request: after CI passes, `vercel pull`, `vercel build`, `vercel deploy --prebuilt` to the staging project as a preview (not production), post the preview URL as a sticky PR comment. Uses a Neon branch created per PR (`neonctl branches create`) and deleted on PR close in a second small workflow.
  Files: .github/workflows/preview.yml, .github/workflows/preview-cleanup.yml.
  Done when: every PR gets a working preview URL with its own database.

- [ ] 0.14 Staging deploy on merge to main [learn]
  Goal: `.github/workflows/deploy-staging.yml` on push to `main`: first call `ci.yml` and stop if it fails (docs/decisions/0001-no-branch-protection.md), then in environment `staging` `vercel build` and `vercel deploy --prebuilt --prod` to the staging project (its "production" is our staging), then a smoke check that fetches the deployed URL and expects 200. Concurrency so deploys queue. No migration step yet: 1.2 adds it with the first migration.
  Files: .github/workflows/deploy-staging.yml.
  Done when: merging a PR updates the staging site within minutes, the run is visible under the `staging` Environment, and a failing check stops the deploy.

- [ ] 0.15 Manual promote to production [learn]
  Goal: `.github/workflows/deploy-production.yml` with `workflow_dispatch` only, input `sha` defaulting to the current `main` head, environment `production` (which pauses for the owner's approval), checks out that sha, `vercel build` and `vercel deploy --prebuilt --prod` to the production project, smoke check, creates a git tag `release-YYYYMMDD-HHMM` and a GitHub Release with the commit list since the last tag. No migration step yet: 1.2 adds it. Document in docs/DEPLOY.md part 2: how to promote, how to roll back (re run with the previous release tag's sha).
  Files: .github/workflows/deploy-production.yml, docs/DEPLOY.md.
  Done when: running the workflow waits for approval, then deploys the chosen commit to production, and a second run with an older sha rolls back.

- [ ] 0.16 Dependabot and CODEOWNERS
  Goal: `.github/dependabot.yml` weekly for npm and github-actions, grouped minor and patch updates. `.github/CODEOWNERS` with the owner. PR template `.github/pull_request_template.md` with the sections from docs/contributing/pull-requests.md.
  Files: .github/*.
  Done when: template appears on new PRs.

- [ ] 0.17 Claude review bot
  Goal: `.github/workflows/claude-code-review.yml` and `claude.yml`, adapted from vandrekalender-wp: review every PR against docs/principles and docs/decisions, post one summary comment that ends with a verdict line, and fail when no review was posted. Owner installs the Claude GitHub App on the repo and adds the secret CLAUDE_CODE_OAUTH_TOKEN (from `claude setup-token`).
  Files: .github/workflows/claude-code-review.yml, .github/workflows/claude.yml, docs/contributing/pull-requests.md.
  Done when: a new PR gets a review comment.

- [ ] 0.18 Landing page with email signup (needs a decision first)
  Decide first (owner): where the emails are stored (a Resend audience, or our own table, which needs 0.12 and 1.1 first and moves the migration step from 1.2 here), and the season to announce.
  Goal: one page in Bulgarian and English: what Ходом марш is, Sofia, 10 km and 30 km, and a "tell me when registration opens" form with an email field, a consent text, a success and an error state, and a way to unsubscribe. A short privacy page that says what is stored and why. No date and no prices until the owner gives them.
  Files: src/app/[locale]/page.tsx, src/app/[locale]/privacy/page.tsx, src/components/signup/*, messages/*.json.
  Done when: an address submitted on the page is stored once, also when it is sent twice, and the page looks right at 360 px and 1280 px.

## Section 1: database

- [ ] 1.1 Drizzle setup
  Goal: install drizzle-orm, drizzle-kit, the Neon serverless driver. `src/db/index.ts` exports a `db` instance. `drizzle.config.ts` points to `src/db/schema.ts` and `drizzle/` for migrations. Scripts `db:generate`, `db:migrate`, `db:studio`.
  Files: src/db/index.ts, drizzle.config.ts, package.json.
  Done when: `pnpm db:studio` opens against a Neon dev database (owner supplies DATABASE_URL).

- [ ] 1.2 Schema: event and distance
  Goal: tables `event` (id, slug unique, name, date, city, description, status enum draft/open/closed/finished, created_at) and `distance` (id, event_id fk, name, km numeric, capacity int, start_time, cutoff_minutes int). Generate migration. Add `pnpm db:migrate` before the deploy step in every deploy workflow that exists (preview, staging, production), against that environment's database.
  Files: src/db/schema.ts, drizzle/0000_*.sql, .github/workflows/*.yml.
  Done when: migration applies cleanly on a fresh database, and merging the PR applies it on staging.

- [ ] 1.3 Schema: price
  Goal: table `price` (id, distance_id fk, amount_cents int, currency char(3) default EUR, valid_from, valid_to, label enum early/regular/late). Migration.
  Files: src/db/schema.ts, drizzle/0001_*.sql.
  Done when: migration applies.

- [ ] 1.4 Seed script
  Goal: `pnpm db:seed` inserts one event (Sofia, placeholder date, status draft), two distances (10 km capacity 150, 30 km capacity 250), and early/regular/late prices for each with placeholder amounts. Idempotent: running twice does not duplicate.
  Files: src/db/seed.ts, package.json.
  Done when: seed runs twice and the counts stay the same.

- [ ] 1.5 Query layer
  Goal: `src/db/queries/events.ts` with `getOpenEvent()`, `getEventBySlug(slug)`, `getDistancesWithCurrentPrice(eventId, now)`. Pure functions that take `db` and dates as arguments so they are testable.
  Files: src/db/queries/events.ts, one unit test for the "current price" selection using an in memory fixture.
  Done when: tests pass; a distance with no valid price today returns `currentPrice: null`.

## Section 2: public site

- [ ] 2.1 next-intl
  Goal: install next-intl, `[locale]` segment in app router, bg default without prefix, en under `/en`. `messages/bg.json` and `messages/en.json` with the site name and one nav string. Language switch in the header.
  Files: src/i18n/*, src/app/[locale]/layout.tsx, messages/*.json, middleware.ts.
  Done when: `/` renders Bulgarian, `/en` renders English, switching works.

- [ ] 2.2 Layout and design base
  Goal: install shadcn/ui (button, card, input, label, select, checkbox, dialog). Header with logo placeholder and nav, footer with links to privacy and terms. Mobile first.
  Files: src/components/layout/*, src/app/[locale]/layout.tsx.
  Done when: layout looks correct at 360 px and 1280 px widths.

- [ ] 2.3 Home page
  Goal: hero (event name, city, date from the database, one sentence), the two distances as cards with km and current price, a "Register" button (links to /register, page comes later), three short blocks: what you get, who it is for, how it works. All strings translated.
  Files: src/app/[locale]/page.tsx, src/components/home/*, messages.
  Done when: home renders from seeded data in both languages.

- [ ] 2.4 Route page
  Goal: `/route` with a Komoot embed (iframe, URL from event settings or env), a GPX download link (file in `public/` for now), elevation and checkpoint text as placeholders.
  Files: src/app/[locale]/route/page.tsx.
  Done when: page renders, GPX downloads.

- [ ] 2.5 FAQ, rules, contact
  Goal: `/faq`, `/rules` (includes the waiver text as a versioned constant `WAIVER_VERSION`), `/contact` (email link only, no form). Content as translated markdown or MDX.
  Files: src/app/[locale]/(content)/*, src/content/*.
  Done when: pages render in both languages, waiver version constant exported from one place.

- [ ] 2.6 Privacy and terms
  Goal: `/privacy` and `/terms` pages, placeholder legal text marked TODO for the owner to replace, cookie notice not needed (no tracking cookies) but state that.
  Files: src/app/[locale]/(content)/*.
  Done when: linked from footer, render in both languages.

- [ ] 2.7 SEO and Open Graph
  Goal: metadata per page, canonical URLs, `opengraph-image` route generating a simple image with event name and date, sitemap and robots.
  Files: src/app/[locale]/opengraph-image.tsx, sitemap.ts, robots.ts.
  Done when: a Facebook share debugger preview shows title, description and image.

## Section 3: orders, tickets, payment

- [ ] 3.1 Schema: order, ticket, participant
  Goal: tables `order` (id, distance_id fk, buyer_email, stripe_checkout_session_id unique nullable, stripe_payment_intent_id nullable, amount_cents, currency, status enum pending/paid/refunded/cancelled, hold_expires_at, created_at), `participant` (id, order_id fk, first_name, last_name, birth_year, phone, emergency_contact_name, emergency_contact_phone, shirt_size enum, waiver_version, waiver_accepted_at, marketing_consent bool), `ticket` (id, participant_id fk unique, code unique, status enum valid/checked_in/finished/cancelled). A participant exists from the pending order on; a ticket only after payment, and the unique participant_id means never two for one person. Migration.
  Files: src/db/schema.ts, drizzle/0002_*.sql.
  Done when: migration applies.

- [ ] 3.2 Ticket code generator
  Goal: `src/lib/ticket-code.ts` producing an unguessable, URL safe, human readable code (for example 10 characters from an unambiguous alphabet, no 0/O/1/I). Unit test for length, alphabet and uniqueness over 100k draws.
  Files: src/lib/ticket-code.ts, test.
  Done when: tests pass.

- [ ] 3.3 Pricing and capacity logic
  Goal: `src/lib/pricing.ts` with `quote(distance, prices, quantity, now)` returning unit price, total, label, or an error if no price or capacity exceeded. `capacityLeft(distance, takenCount)`, where taken places are the participants in paid orders plus those in pending orders whose hold has not expired (docs/decisions/0005-pending-orders-hold-places.md). Pure, tested, including boundary dates.
  Files: src/lib/pricing.ts, test.
  Done when: tests cover early/regular/late transitions and sold out.

- [ ] 3.4 Registration form, step 1
  Goal: `/register`: choose distance and quantity (max 5), show the quote, continue. Zod schema shared client and server. No payment yet; on submit, store nothing, just navigate to step 2 with state in the URL or a signed cookie.
  Files: src/app/[locale]/register/page.tsx, src/lib/validation/register.ts.
  Done when: form validates, quote updates, sold out distances are disabled.

- [ ] 3.5 Registration form, step 2
  Goal: per ticket participant fields (from 3.1), buyer email, waiver checkbox with version, marketing consent checkbox unchecked by default. react-hook-form with Zod. On submit call a server action that creates a pending `order` with its participants, no tickets, and returns the order id. In one database transaction: lock the distance row, count the taken places (3.3), refuse with a clear message if too few are left, else insert the order with `hold_expires_at` 35 minutes ahead. This needs an interactive transaction, which the Neon driver supports over WebSockets (`Pool`), not over HTTP.
  Files: src/app/[locale]/register/details/page.tsx, src/app/actions/create-order.ts.
  Done when: a pending order with N participants and no tickets exists after submit, and two simultaneous orders for the last place give one order and one refusal.

- [ ] 3.6 Stripe client and Checkout session
  Goal: install stripe. `src/lib/stripe.ts` client. Route handler `POST /api/checkout` that takes an order id, verifies it is pending and amounts match the current quote, creates a Checkout Session (mode payment, line items per distance, customer_email, metadata order_id, success and cancel URLs, `expires_at` 30 minutes ahead, the shortest Stripe allows), stores the session id on the order, returns the URL. If the order already has an open session, return that one; if its session is complete and only the webhook is still missing, go to the success page. That way an order is never paid twice. For a new session, repeat the capacity check from 3.5 without counting this order, and set `hold_expires_at` to 5 minutes after the session expires, in the same kind of transaction. Step 2 redirects to it.
  Files: src/lib/stripe.ts, src/app/api/checkout/route.ts.
  Done when: test mode redirect to Stripe works with a 4242 card.

- [ ] 3.7 Stripe webhook [learn]
  Goal: `POST /api/stripe/webhook`: read raw body, verify signature with STRIPE_WEBHOOK_SECRET, handle `checkout.session.completed`: find order by session id; if it is not paid yet, in one transaction set it paid, store the payment intent id and create one valid ticket per participant. If it is already paid, skip that part but carry on to what comes after it (the emails in 3.10), so a retry finishes what failed. A payment that arrives after the hold expired still gets its tickets; log it as an error. Handle `checkout.session.expired`: set order cancelled. Log unknown events and return 200. Document local testing with `stripe listen`.
  Files: src/app/api/stripe/webhook/route.ts, docs/STRIPE.md.
  Done when: a test payment flips the order to paid and creates one ticket per participant, and replaying the event changes nothing.

- [ ] 3.8 Success and cancel pages
  Goal: `/register/success?order=<id>`: reads the order from the database and shows paid state or "still processing, refresh" if pending. `/register/cancel`: order stays pending, offer to try again. Never mark anything from these pages.
  Files: src/app/[locale]/register/success/page.tsx, cancel/page.tsx.
  Done when: refreshing success after webhook shows tickets.

- [ ] 3.9 QR code
  Goal: generate the QR as a PNG data URL or an image route `/api/ticket/[code]/qr` (no auth, code is the secret) encoding the ticket code. Use a small library (qrcode).
  Files: src/app/api/ticket/[code]/qr/route.ts.
  Done when: QR scans to the code on a phone.

- [ ] 3.10 Resend and ticket email
  Goal: install resend and @react-email/components. `src/emails/ticket.tsx` template: event, distance, participant name, ticket code, QR image (3.9), what to bring, link to the participant page (route comes in section 4). The webhook sends one email for each ticket of the paid order where `ticket.email_sent_at` is empty (add the column with a migration), and fills it in after each send. If a send fails, return 500 so Stripe retries the event. Pass the ticket id as Resend's idempotency key, which stops a duplicate for 24 hours if we crash between sending and saving.
  Files: src/lib/email.ts, src/emails/ticket.tsx, migration.
  Done when: test payment delivers one email per ticket to the buyer, and after a failed send a replayed event sends only the missing ones.

- [ ] 3.11 End to end test
  Goal: Playwright test: open home, register one ticket for 10 km, fill details, pay with Stripe test card, simulate webhook (call the handler with a constructed event and the test signing secret, or use stripe CLI in CI if feasible), assert success page shows the ticket and the database has a paid order.
  Files: e2e/register.spec.ts, playwright.config.ts, CI job.
  Done when: test passes locally and in CI.

## Section 4: participant accounts [learn]

- [ ] 4.1 Auth.js install and adapter [learn]
  Goal: install next-auth@beta and @auth/drizzle-adapter. Add the Auth.js tables to the schema (user, account, session, verificationToken) and migrate. `src/auth.ts` config with database session strategy, no providers yet. Route handler `/api/auth/[...nextauth]`. Explanation: what each table is for.
  Files: src/auth.ts, src/app/api/auth/[...nextauth]/route.ts, schema, migration.
  Done when: `/api/auth/session` returns null without error.

- [ ] 4.2 Email provider via Resend [learn]
  Goal: configure the Email (magic link) provider using a custom `sendVerificationRequest` that sends through Resend with a React Email template. AUTH_SECRET and AUTH_URL in env. Login page `/login` with an email field. Explanation: token creation, hashing, expiry, callback URL check, session cookie.
  Files: src/auth.ts, src/emails/magic-link.tsx, src/app/[locale]/login/page.tsx.
  Done when: entering an email sends a link, clicking it creates a session row and a cookie.

- [ ] 4.3 Protected route helper [learn]
  Goal: `src/lib/session.ts` with `requireUser()` for server components and actions, redirecting to `/login?callbackUrl=` when missing. Explanation: how the cookie is read server side, why callbackUrl must be same origin.
  Files: src/lib/session.ts.
  Done when: a test page under `/account` redirects when logged out.

- [ ] 4.4 My tickets page
  Goal: `/account`: list tickets where the order buyer_email or participant email equals the logged in user's email (add participant.email column with migration, populated in 3.5). Show distance, participant name, status, ticket code, link to QR.
  Files: src/app/[locale]/account/page.tsx, migration, update 3.5 form.
  Done when: a buyer sees all tickets from their orders.

- [ ] 4.5 Edit participant details
  Goal: from `/account`, edit participant fields (not distance) until `event.date` minus 7 days. Server action with Zod, ownership check.
  Files: src/app/[locale]/account/ticket/[id]/page.tsx, action.
  Done when: edits save, and are refused after the cutoff and for other people's tickets.

- [ ] 4.6 Logout and account link in header
  Goal: header shows Login or account email plus Logout. Logout invalidates the database session.
  Files: src/components/layout/header.tsx.
  Done when: logout removes the session row.

- [ ] 4.7 Auth explainer doc [learn]
  Goal: `docs/AUTH.md` written by the owner with Claude's help: the whole flow in the owner's own words, with a sequence diagram in Mermaid. Claude drafts, owner rewrites.
  Files: docs/AUTH.md.
  Done when: owner has rewritten it and can explain it without the doc.

## Section 5: event day tools

- [ ] 5.1 Admin role
  Goal: `user.role` column (participant/admin) with migration. `requireAdmin()` helper. Owner's email promoted via seed or a one off script.
  Files: schema, migration, src/lib/session.ts.
  Done when: `/admin` redirects non admins.

- [ ] 5.2 Schema: checkin
  Goal: table `checkin` (id, ticket_id fk, type enum start/finish, at, by_user_id fk). Unique on (ticket_id, type). Migration.
  Files: schema, migration.
  Done when: migration applies.

- [ ] 5.3 Check in page, manual code
  Goal: `/admin/checkin`: input for a ticket code, shows participant name, distance and status, buttons "Check in start" and "Check in finish". Refuses invalid, cancelled, and already checked in codes with a clear message. Server actions, admin only. Large touch targets.
  Files: src/app/[locale]/admin/checkin/page.tsx, actions.
  Done when: works on a phone one handed.

- [ ] 5.4 Check in page, camera scan
  Goal: add QR scanning with html5-qrcode (client component), on scan fill the code and look it up automatically. Fallback to manual entry stays.
  Files: src/components/admin/qr-scanner.tsx.
  Done when: scanning a ticket QR on a phone checks in within two seconds.

- [ ] 5.5 Admin overview
  Goal: `/admin`: per distance sold, capacity left, checked in at start, finished. Orders table with search by email, status filter, link to Stripe dashboard for each payment.
  Files: src/app/[locale]/admin/page.tsx.
  Done when: numbers match the database.

- [ ] 5.6 CSV exports
  Goal: `/api/admin/export/start-list.csv` and `finishers.csv`, admin only, UTF 8 with BOM so Excel opens Cyrillic correctly.
  Files: route handlers.
  Done when: files open correctly in Excel and Numbers.

- [ ] 5.7 Refund
  Goal: admin action to refund an order through Stripe (full refund), set order refunded and tickets cancelled, handle `charge.refunded` in the webhook for refunds done in the Stripe dashboard.
  Files: action, webhook update.
  Done when: both paths leave the database consistent.

- [ ] 5.8 Public finishers page
  Goal: `/finishers`: list of finishers (first name plus last initial, distance) shown only when event status is finished and participant has not opted out (add `participant.public_result` bool default true, migration, checkbox in 3.5).
  Files: page, migration, form update.
  Done when: page is empty before the event and lists finishers after.

## Section 6: go live checklist (owner tasks, Claude documents)

- [ ] 6.1 docs/GO-LIVE.md: custom domain hodommarch.bg on the production Vercel project and staging.hodommarch.bg on staging, Resend domain verification (SPF, DKIM), Stripe live keys and live webhook endpoint in the production Environment secrets, Vercel Pro upgrade, Sentry, environment variable review, Neon point in time restore test, first promote to production via the manual workflow.
- [ ] 6.2 Replace all placeholder texts and legal pages (owner).
- [ ] 6.3 Live payment of the smallest amount and refund (owner).
- [ ] 6.4 Open registration: set event status to open (owner).

## Backlog (edition two, do not start)

Coupons, team registrations, Google login as second provider, timing integration, multiple events and cities, organizer dashboard, waiting list when sold out, Sentry, rate limiting on public routes, admin audit log.
