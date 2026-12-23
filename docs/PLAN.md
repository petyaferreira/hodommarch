# Website and registration: build plan

Status: decided: custom build with Next.js, deployed on Vercel.

## Scope

The site is the marketing page and the registration system for the first edition of the event, and a public portfolio project.

Edition one needs exactly seven things: a marketing page, a registration form, payment, a ticket with a QR code, a participant page, a check in page, and an admin list. Everything else is edition two.

## Technology decisions and reasons

Each choice below is written as decision, alternatives, reason.

Framework: Next.js (App Router, TypeScript). Alternatives: Remix, SvelteKit, plain React with an Express API. Reason: widely used, and server components plus route handlers mean one codebase for pages, API and webhooks.

Hosting: Vercel. Alternatives: GCP Cloud Run, Fly.io, a VPS. Reason: no infrastructure to run, preview deployments per branch, made by the Next.js team so nothing fights the framework. The Hobby plan is free for a non commercial project; move to Pro when tickets go on sale, because the Hobby terms exclude commercial use.

Database: PostgreSQL on Neon. Alternatives: Vercel Postgres, Supabase, PlanetScale. Reason: Neon has a free tier, a database branch per preview deployment, and connects from Vercel's serverless functions without a connection pool headache.

ORM: Drizzle. Alternatives: Prisma, raw SQL with a query builder. Reason: SQL like syntax so the SQL stays visible, small and fast on serverless, migrations are plain SQL files that can be reviewed.

Authentication: Auth.js (NextAuth v5) with email magic links. Alternatives: Clerk, Supabase Auth, Lucia, building sessions by hand. Reason: no passwords to store or reset, participants log in with the email they registered with, and Auth.js is open enough to see what it does. This is the piece to understand rather than just configure: how the session cookie is created and verified, how the verification token for the magic link is stored and expired, why the callback URL must be validated, and how the JWT session strategy differs from the database session strategy. The database strategy is used here, so sessions are rows that can be looked at and revoked. Google login can come later as a second provider.

Payments: Stripe Checkout (hosted page) plus a webhook. Alternatives: Stripe Elements embedded in the site, myPOS, ePay.bg, Paddle. Reason: Checkout gives a finished, localized payment page with cards, Apple Pay and Google Pay, handles 3D Secure and receipts, and keeps card data out of the site entirely. The webhook is the source of truth: a ticket exists only when Stripe says the payment succeeded, never because the browser came back to a success page. Build with a test account from day one.

Email: Resend. Alternatives: Postmark, Brevo, Mailgun. Reason: simplest API for Next.js, free tier covers a first edition, React Email for templates. Needs the sending domain verified with SPF and DKIM on hodommarch.bg.

Styling: Tailwind CSS with shadcn/ui components. Reason: fast and standard.

Internationalisation: next-intl, Bulgarian default, English second. Reason: cheap to add at the start, expensive to add later. Edition one can ship Bulgarian only with English keys in place.

Maps: Komoot embed plus a GPX download. Nothing custom.

Validation and forms: Zod schemas shared between the form and the API, react-hook-form on the client.

Testing: Vitest for unit tests of pricing and ticket logic, Playwright for one end to end flow (register, pay with a Stripe test card, receive ticket, check in).

Tooling: pnpm, ESLint, Prettier, public GitHub repo, GitHub Actions running lint, typecheck and tests on every pull request and doing all deployments with the Vercel CLI (see [deployment.md](deployment.md)).

Monitoring: Vercel analytics and logs to start, Sentry free tier once tickets go on sale.

## Data model

Keep it this small until edition one has happened.

event: id, slug, name, date, city, description, status (draft, open, closed, finished).

distance: id, event_id, name (10 km, 30 km), km, capacity, start_time, cutoff_minutes.

price: id, distance_id, amount_cents, currency, valid_from, valid_to, label (early, regular, late).

order: id, distance_id, buyer_email, stripe_checkout_session_id, stripe_payment_intent_id, amount_cents, currency, status (pending, paid, refunded, cancelled), hold_expires_at, created_at. A pending order holds its places until hold_expires_at ([decision 0005](decisions/0005-pending-orders-hold-places.md)).

ticket: id, participant_id, code (random, unguessable, goes in the QR), status (valid, checked_in, finished, cancelled). Created by the Stripe webhook, one per participant.

participant: id, order_id, first_name, last_name, birth_year, phone, emergency_contact_name, emergency_contact_phone, shirt_size, waiver_version, waiver_accepted_at, marketing_consent.

checkin: id, ticket_id, type (start, finish), at, by_user_id.

user: Auth.js tables (user, account, session, verification_token). A user is linked to participants by email.

## Phases

The detailed tasks are [GitHub issues](https://github.com/petyaferreira/hodommarch/issues), numbered in the order to build them. The landing page and the deploys come before the rest of their phases, so the page can go live early.

0. Repository, standards, CI and deployment.
1. Database.
2. Public site.
3. Orders, tickets and payment.
4. Participant accounts.
5. Event day tools.
6. Go live.

Not in edition one: timing integration, multiple events and cities, organizer dashboard, coupons, team registrations, Google login, a mobile check in app, a waiting list when sold out, rate limiting on public routes, an admin audit log.
