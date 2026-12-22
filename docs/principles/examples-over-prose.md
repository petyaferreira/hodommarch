# Examples over prose

Show one example that matches the current code. When a procedure has several steps, make it a script. A page about a procedure keeps three things: when it applies, the command, and what failure looks like.

## Example

- When: before every PR, and in CI on every push.
- Command: `./validate.sh`
- Failure: `validate: failed checks: lint format`, exit 1. Each failed check prints its own fix.
