# 0005: A pending order holds its places while the buyer pays

Decided 22 December 2026 with Petya.

## Decision

A pending order holds its places for about 30 minutes. Places are counted per start slot ([decision 0006](0006-start-slots.md)). Taken places are the participants in paid orders plus those in pending orders whose `hold_expires_at` is in the future. Capacity is checked in the same database transaction that creates the hold, with the rows of the chosen slots locked, always in id order so two orders cannot block each other.

The Stripe Checkout session expires after 30 minutes and the hold 5 minutes later, so a payment made in the last minute still has its place when the webhook arrives.

## Why

Without a hold, two people can pay for the last place, and one of them needs a refund and an apology. An expired hold frees its places by itself, because the count looks at the time: no scheduled job has to clean up.

30 minutes is the shortest expiry Stripe allows for a [Checkout session](https://docs.stripe.com/api/checkout/sessions/create).

## Alternatives considered

- Check capacity only when the order is created: simpler, but it can oversell.
- Check again in the webhook and refund when full: the buyer has already paid.
- A counter of places left on `start_slot`: a second copy of something the orders already say, and it can drift.

## Revisit when

Abandoned orders visibly block places in a nearly full slot.
