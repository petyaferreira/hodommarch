# Engineering principles

How we build, one rule per page. Some examples are from [vandrekalender-wp](https://github.com/petyaferreira/vandrekalender-wp); replace one when this repo has a better one.

| Principle | When to open it |
|---|---|
| [Clean up after every change](cleanup.md) | Replacing or removing anything |
| [Normalized source of truth](normalized-source-of-truth.md) | Storing a value that could be computed from data you already have |
| [Fail loudly at the right layer](fail-loudly.md) | Something could be missing and the code could carry on quietly |
| [Two-way and one-way doors](two-way-doors.md) | Changing URLs, stored data or production data |
| [Test what a buyer would notice](test-behaviour.md) | Adding or changing a test |
| [Examples over prose](examples-over-prose.md) | Writing docs or a script |
| [Dependabot watches every dependency file](dependabot-for-dependencies.md) | Adding a dependency or a `package.json` |
| [Keep agent context lean](lean-agent-context.md) | Editing `CLAUDE.md` or an `index.md`, or deciding where a rule belongs |

## Where this comes from

The structure (a small map, principles, decision records, one check command) and most of these rules are inspired by [Kody](https://github.com/kody-hq/kody) by Kent C. Dodds, first tried in Vandrekalender. The text here is our own. Kody has [its own license](https://github.com/kody-hq/kody/blob/main/LICENSE) that limits commercial use, so take ideas from it, not text or code.
