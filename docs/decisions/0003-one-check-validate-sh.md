# 0003: `./validate.sh` is the one check, locally and in CI

Decided 22 December 2026 with Petya.

## Decision

One script says whether a change is ready. It runs the pnpm commands (lint, typecheck, format check, tests, build) and the repo's own checks, such as the size of `CLAUDE.md`. CI runs the same script. It never changes source files, runs every check even after one fails, and ends with the names of the failed ones.

## Why

Green locally means green in CI, for every person and agent, in any tool. It is the same command as in Vandrekalender, so there is one habit for both projects.

## Alternatives considered

- A `pnpm check` script: stops at the first failure and has no good place for checks that are not npm tools.
- Claude Code hooks that check after each edit: only work inside Claude Code.

## Revisit when

The script gets too slow to run before every PR.
