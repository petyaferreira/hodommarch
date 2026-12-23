# Website and registration: build plan

Status: decided: custom build with Next.js, deployed on Vercel.

## Scope

The site is the marketing page and the registration system for the first edition of the event, and a public portfolio project.

Edition one needs: a marketing page with a calendar of walks, a page per walk, a registration form with a cart, payment, a ticket with a QR code, a participant page, a check in page, an admin overview where records can be edited, an admin form to add walks, and start slots that participants choose before the walk. Everything else is edition two.

## How it works for the visitor

1. The home page presents Ходом марш and lists the upcoming walks. Each walk has a city and a date.
2. The walk page shows its distances (in Sofia: 10, 30 and 50 km), each with its own price, GPX file, cutoff time and planned start. The longest distance starts first.
3. Buying a ticket does not include an exact start time. About a week before the walk an admin creates start slots from the number of participants plus some spare places, for example 50 people every 30 minutes, and everyone gets an email to choose one. Registration stays open until a time set per walk, which can be the day itself; late buyers choose a slot right after paying ([decision 0006](decisions/0006-start-slots.md)).
4. The cart holds tickets for one walk, also for different distances ([decision 0007](decisions/0007-one-order-one-walk.md)).
5. The buyer logs in, or creates an account with name, email and birthdate, before paying ([decision 0008](decisions/0008-account-before-payment.md)).
6. Their own details are filled in from the account. For every other person they enter name, email and birthdate. The buyer is the guardian of a child; the age limits wait for [#69](https://github.com/petyaferreira/hodommarch/issues/69).
7. They pay by card, Apple Pay or Google Pay on the Stripe page.
8. After payment the buyer gets a confirmation email with every ticket. A participant with another email gets their own ticket there: start number and QR code. The start time follows once a slot is chosen.
9. The buyer lands on their account page: upcoming and past walks, QR codes, their own details, the details of the people they bought tickets for, and later the choice of start slot.
10. The admin overview shows each participant with name, email, birthdate, walk, date, distance, start time and price paid. An admin can edit the details.
11. An admin adds a walk in a form with steps: details, distances and prices, images and GPX files, review and publish. It stays a draft until published.

The account and admin pages always read from the database and never from a cache. An open page fetches again when its tab gets focus, and every 30 seconds while it is visible. So an admin's change reaches the participant without a reload, and there is no websocket service to run.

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

Files (walk images, GPX): Vercel Blob. Alternatives: the `public/` folder, S3 or Cloudflare R2. Reason: an admin uploads files while the site runs, and `public/` only changes with a deploy; Blob needs no extra provider next to Vercel.

Validation and forms: Zod schemas shared between the form and the API, react-hook-form on the client.

Testing: Vitest for unit tests of pricing and ticket logic, Playwright for one end to end flow (register, pay with a Stripe test card, receive ticket, check in).

Tooling: pnpm, ESLint, Prettier, public GitHub repo, GitHub Actions running lint, typecheck and tests on every pull request and doing all deployments with the Vercel CLI (see [deployment.md](deployment.md)).

Monitoring: Vercel analytics and logs to start, Sentry free tier once tickets go on sale.

## Data model

Keep it this small until edition one has happened.

One event has many distances. In PostgreSQL that is not an array inside `event`: each distance is its own row in `distance`, and its `event_id` says which walk it belongs to. The code still gets a walk with a list of distances, because the query joins them. Separate rows let a price, a slot or a participant point to exactly one distance.

event: id, slug, name, date, city, meeting_point, description, registration_closes_at, status (draft, open, closed, finished). One row per walk. Tickets are sold while the status is open and registration_closes_at has not passed; closed stops sales early. The four texts have a Bulgarian and an English column each (name_bg, name_en).

event_image: id, event_id, url, alt_bg, alt_en, position. The first one is the cover.

distance: id, event_id, name (10 km, 30 km, 50 km), km, capacity (the most tickets we sell), planned_start_at, cutoff_minutes (counted from the walker's own start), gpx_url.

start_slot: id, distance_id, starts_at, capacity. Empty until about a week before the walk.

price: id, distance_id, amount_cents, currency, valid_from, valid_to, label (early, regular, late).

order: id, event_id, user_id (the buyer), stripe_checkout_session_id, stripe_payment_intent_id, amount_cents, currency, status (pending, paid, refunded, cancelled), hold_expires_at, created_at. A pending order holds its places until hold_expires_at ([decision 0005](decisions/0005-pending-orders-hold-places.md)).

participant: id, order_id, distance_id, start_slot_id (empty until a slot is chosen), amount_cents (the price of this place when it was bought), first_name, last_name, email, birth_date, phone, emergency_contact_name, emergency_contact_phone, shirt_size, waiver_version, waiver_accepted_at, guardian_accepted_at (only for a child; the guardian is the buyer), marketing_consent.

ticket: id, participant_id, event_id, start_number (unique within the walk), code (random, unguessable, goes in the QR), status (valid, checked_in, finished, cancelled). Created by the Stripe webhook, one per participant.

checkin: id, ticket_id, type (start, finish), at, by_user_id.

user: Auth.js tables (user, account, session, verification_token), with first_name, last_name, birth_date and role added to user. A user sees the tickets they bought and those with their email.

## Phases

The detailed tasks are [GitHub issues](https://github.com/petyaferreira/hodommarch/issues), built in the order their "Waits for" lines give. The landing page and the deploys come before the rest of their phases, so the page can go live early.

0. Repository, standards, CI and deployment.
1. Database.
2. Public site.
3. Login and profile.
4. Orders, tickets, payment and the account page.
5. Event day tools.
6. Go live.

Not in edition one: timing integration, several walks in one order, coupons, team registrations, Google login, a mobile check in app, a waiting list when sold out, rate limiting on public routes, an admin audit log.
