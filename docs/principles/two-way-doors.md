# Two-way and one-way doors

A two-way door is cheap to reverse: ship it and change it if it is wrong. A one-way door is expensive to undo once it reaches production. Spend the review there, and ask Petya before walking through one.

- **One-way:** public URLs, the database schema once it holds real data, participant data, ticket codes that have been emailed, anything that charges or refunds money, emails to participants.
- **Two-way:** CSS, copy, components, docs, checks, CI steps.

## Example

Vandrekalender changed its event URLs after Google had indexed hundreds of them. The old ones returned 404, and the redirect that fixed it can never be removed.
