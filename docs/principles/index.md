# Engineering principles

Short rules for how we build. Open only the page the task needs. They come from [vandrekalender-wp](https://github.com/petyaferreira/vandrekalender-wp), where they were learned the hard way, so some examples are from there. Replace an example when this repo has a better one.

| Principle | When to open it |
|---|---|
| [Clean up after every change](cleanup.md) | Replacing or removing anything |
| [Normalized source of truth](normalized-source-of-truth.md) | Storing a value that could be computed from data you already have |
| [Fail loudly at the right layer](fail-loudly.md) | Something could be missing and the code could carry on quietly |
| [Two-way and one-way doors](two-way-doors.md) | Changing URLs, stored data or production data |
| [Examples over prose](examples-over-prose.md) | Writing docs, or a procedure with several steps |
| [Dependabot watches every dependency file](dependabot-for-dependencies.md) | Adding a dependency or a `package.json` |
| [Keep agent context lean](lean-agent-context.md) | Editing `CLAUDE.md` or an `index.md`, or deciding where a rule belongs |
