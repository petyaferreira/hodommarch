# Pull requests

Every PR starts from an issue ([tasks-and-issues.md](tasks-and-issues.md)). Petya reviews and merges every PR ([decision 0004](../decisions/0004-petya-merges-every-pr.md)).

## Before opening a PR

- The checks pass ([code-standards.md](code-standards.md#checks)). If they were already red before you started, report that and stop.
- Test the change by running it. Say in the PR which tests you ran and which you could not run, for example anything that needs clicking in the browser.
- When a test shows the change doing something wrong, find the cause and fix it in this PR. Never write it down as a known limitation without having looked.
- Verify frontend changes with a screenshot of each state, at 360 px and 1280 px.
- Update the docs the change affects.
- When the change replaces or removes something, `git grep` its old names and fix every hit ([cleanup.md](../principles/cleanup.md)).
- If the change chose one approach over a real alternative that someone could propose again, add a [decision record](../decisions/index.md) in the same PR.
- Stage files by path (`git add <file>`), never `git add -A` or `git add .`: Petya may have her own untracked work in the checkout.
- Keep the diff under about 300 changed lines, not counting lockfiles and generated files. If it does not fit, propose a split.

## The description

- **What:** two or three sentences.
- **Why:** the issue (`Closes #<n>`) and the decision record, if one applies.
- **Door:** two-way or one-way ([what that means](../principles/two-way-doors.md)).
- **How to verify:** exact commands or clicks.
- **Explanation:** see below.
- **Notes for Petya:** doubts, placeholders she must fill in, new secrets, follow-ups.

### Explanation

Petya uses this project to learn every part of the stack. Walk through what was done and why in plain language, as if to a colleague who will maintain it: what each new file is for, what each new config option does, what would happen without it, and what to read next. Refer to file names and lines.

Issues labelled `learn` get the deepest explanation. For authentication that means: what is stored and where, what is signed, what expires when, and what would break if a step were skipped.

## Review

- Treat review comments as suggestions, not orders. Fix the ones that are correct. If you disagree, reply with the reason and leave the code.
- Push fixes to the same branch.
- Stop after 3 review rounds and ask Petya what to do.
- Finish the steps an agent can do before you report the PR ready. Never move them to a follow-up issue because they are "not a merge blocker". Tell Petya plainly about the steps only she can do.
