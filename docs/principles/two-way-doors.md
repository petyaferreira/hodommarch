# Two-way and one-way doors

Some changes can be undone with one more PR. Others cannot be undone once they reach production, or only at a high price. Review time goes to the second kind, and Petya says yes before we do one. Every PR description says which kind it is.

- **One-way:** public URLs, the database schema once it holds real data, participant data, ticket codes that have been emailed, anything that charges or refunds money, emails to participants.
- **Two-way:** CSS, copy, components, docs, checks, CI steps.

## Example

Vandrekalender changed its event URLs after Google had indexed hundreds of them. The old ones returned 404, and the redirect that fixed it can never be removed.
