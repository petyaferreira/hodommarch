# 0004: Petya merges every PR

Decided 22 December 2026 with Petya.

## Decision

Agents open PRs and never merge them. `.claude/settings.json` denies the merge commands, force pushes and pushes to `main`.

## Why

The project is new and Petya uses it to learn the stack, so she reads every change.

## Alternatives considered

Agents merge low-risk docs PRs through a script, as in Vandrekalender. That needs the review bot and CI, which do not exist here yet.

## Revisit when

CI and the review bot are in place and docs PRs take Petya's time without needing it.
