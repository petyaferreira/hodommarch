# Harness engineering

The repo is set up so an agent can take an issue to a reviewed PR without someone watching each step. Petya steers (priorities, decisions, merges); agents do the implementation. Petya's attention is the scarce resource.

## The loop

1. The issue says what is wrong or wanted ([tasks-and-issues.md](tasks-and-issues.md)).
2. Implement.
3. Run the checks, then test the change ([pull-requests.md](pull-requests.md)).
4. Capture what was learned in the repo: a doc, a check, a script. Chat history and one machine's local agent memory are lost to the next agent. When Petya corrects how an agent works, put the rule in the page that owns it, in the same session, as a PR.
5. When the same mistake or review comment comes up twice, turn it into the strongest cheap guardrail that works.

## Guardrails, strongest first

1. **A check in `./validate.sh`**, when the mistake is visible without guessing. Put the why and the fix in the failure message.
2. **A test**, when the failure is behaviour.
3. **A script**, when the workflow has several steps.
4. **The review bot prompt**, for judgement calls a script cannot make.
5. **Docs**, to describe how things work and point at the check. A rule that lives only in prose is last.

`./validate.sh` and the review bot do not exist yet: issues [#10](https://github.com/petyaferreira/hodommarch/issues/10) and [#12](https://github.com/petyaferreira/hodommarch/issues/12).

Inspired by [Kody's harness engineering guide](https://github.com/kody-hq/kody/blob/main/docs/contributing/harness-engineering.md) and OpenAI's [Harness engineering](https://openai.com/index/harness-engineering/).
