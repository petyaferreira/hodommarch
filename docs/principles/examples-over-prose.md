# Examples over prose

A short, real example teaches faster than a paragraph and is easier to keep correct. Take it from the code as it is today, and update it when the code changes.

If someone has to follow more than two or three steps, write a script and document the script: when to run it, the command, and how it looks when it fails.

## Example

- When: before every PR, and in CI on every push.
- Command: `./validate.sh`
- Failure: `validate: failed checks: lint format`, exit 1. Each failed check prints its own fix.
