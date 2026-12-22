# 0002: Tasks are GitHub issues, not a file in the repo

Decided 22 December 2026 with Petya.

## Decision

GitHub Issues is the only to-do list. The starting backlog was a file, TASKS.md; its tasks became issues and the file was deleted.

## Why

Petya already works this way in Vandrekalender. A PR closes its issue by itself, a discussion stays with its task, and two PRs never conflict over the same task file.

## Alternatives considered

- TASKS.md in the repo: every PR has to edit it.
- Trello: a second place to keep in sync.

## Revisit when

Issues stop being enough to see what is next.
