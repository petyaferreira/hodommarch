# Normalized source of truth

Keep each fact in one place. Anything that can be computed from it is computed when it is read, not stored as a second copy that has to be kept in sync.

## Example

"How many places are left" is computed from the start slot's capacity and its taken places. There is no `places_left` column, because a refund or a failed webhook would leave it wrong.

A copy is right when it records what was true at a moment: `order.amount_cents` is what the buyer paid, and must not change when the price does.

The same goes for code: one function answers one question, used everywhere, instead of three copies that drift.
