# Fail loudly at the right layer

Stop where the problem is first known, with a message that names what is missing and how to fix it. A silent fallback moves the problem to a place where nobody can see the cause.

## Examples

- A missing environment variable stops the app at startup with the variable's name, not at the first payment.
- A distance with no valid price today says so. It never falls back to 0.
- A check that cannot run (missing `node_modules`) is a failed check with the install command, never a skipped one.
- A `catch` that continues, for example when a ticket email fails after a payment, logs the error and says what the buyer is missing.

Fix the cause, not the symptom. A longer timeout or a retry is only a temporary step, with an issue for the real fix.
