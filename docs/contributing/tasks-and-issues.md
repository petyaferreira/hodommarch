# Tasks and issues

GitHub Issues is the project's to-do list ([decision 0002](../decisions/0002-github-issues-for-tasks.md)).

The build plan is issues [#4](https://github.com/petyaferreira/hodommarch/issues/4) to [#63](https://github.com/petyaferreira/hodommarch/issues/63), plus [#67](https://github.com/petyaferreira/hodommarch/issues/67) to [#69](https://github.com/petyaferreira/hodommarch/issues/69) and [#71](https://github.com/petyaferreira/hodommarch/issues/71) to [#76](https://github.com/petyaferreira/hodommarch/issues/76). Next is the lowest open number whose "Waits for" issues are closed.

## Starting work

- Work starts from an issue. Read it first (`gh issue view <n>`). If Petya asks for something that has no issue yet, create one.
- One issue, one branch, one PR. Never combine issues.
- An issue labelled `needs-decision` waits for Petya. Ask her, do not guess.
- Branch from `main`: `fix/<issue>-<short-name>` for bugs, `feature/<issue>-<short-name>` otherwise, for example `feature/12-stripe-webhook`.
- The PR says `Closes #<n>`, so merging closes the issue. A PR that does part of an issue says `Part of #<n>`.

## Something found outside the current task

Fix it now, file it, or drop it. Never a note in a doc or a TODO in code.

- **Fix it in the current PR** when it is small, low risk and in files the PR already changes. Say so in the PR.
- **File an issue** when it is real (you checked), it will matter again, and the next agent can act on it without this session: what is wrong, where, and how to see it. Search first: `gh issue list --state open --search "<words>"`. Do not ask Petya before filing; tell her the number and title.
- **Otherwise drop it.**

Write an issue so another agent can do it alone in one small PR: one change, the files involved, and how to check it is done. If it must wait for another issue, say which in the first line.

## Labels

`./setup-labels.sh` creates them: `bug`, `enhancement`, `documentation`, the areas `setup`, `site`, `payments`, `accounts` and `event-day`, plus:

- `needs-decision`: Petya decides before any work starts
- `owner`: only Petya can do it (settings, accounts, legal texts)
- `learn`: the PR's Explanation goes deepest here
- `later`: wanted, but not now

## Docs

Docs describe how things work now. Open work in a doc is a one-line link to its issue, not a to-do list.
