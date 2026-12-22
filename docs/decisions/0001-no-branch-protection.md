# 0001: No branch protection on `main`

Decided 22 December 2026 with Petya.

## Decision

`main` has no branch protection and no required status checks. Agents never push to `main` and never merge.

## Why

The same setup works in Vandrekalender. Petya is the only one who merges, and sometimes she needs to merge a PR with a check that is red for a known reason, such as a change to the review workflow itself. What protects staging is that it deploys only when the checks pass on `main`; production is promoted by hand.

## Alternatives considered

Required checks and required reviews on `main`.

## Revisit when

A second person or an agent gets to merge.
