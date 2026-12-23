# 0008: The buyer logs in before paying

Decided 23 December 2026 with Petya.

## Decision

Choosing distances, slots and tickets needs no login. Before entering participants, the buyer logs in with the link sent to their email; a new buyer also fills in name, address and birthdate. The cart is in the URL the link returns to, so it survives opening the email on another device.

The cart does not hold places. The hold starts when the participants are submitted ([decision 0005](0005-pending-orders-hold-places.md)).

## Why

A mistyped email is caught before any money is taken. The buyer always has an account where the tickets are.

## Alternatives considered

- Confirm the email after paying: one step less, but with a mistyped email the buyer gets no ticket and cannot log in.
- Buy without an account: the buyer could not see or edit the tickets.

## Revisit when

Many buyers stop at the login step.
