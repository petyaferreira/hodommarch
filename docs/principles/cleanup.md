# Clean up after every change

When you replace or remove something (a service, a function, a field, a behaviour), remove everything that belonged to the old version in the same change:

- Dead code: unused constants, functions, imports, CSS, packages, environment variables, columns nothing reads any more.
- Names that describe the old behaviour.
- Comments and docs that describe the old behaviour.

Before calling a change done, `git grep` the old names and go through every hit. If a leftover belongs to a part that a later PR replaces, leave it and name that PR in the description. Never leave commented-out code "just in case"; git history keeps it.

## Example

When a CI job was renamed in Vandrekalender, the same PR updated the comment in the workflow, the deployment page, `CLAUDE.md`, the README and a script's help text.
