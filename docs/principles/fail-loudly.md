# Fail loudly at the right layer

Fail at the layer that can name what is missing and say how to fix it. A quiet fallback hides which fact was missing, and the problem shows up later somewhere else.

## Examples

- A missing environment variable stops the app at startup with the variable's name, not at the first payment.
- A distance with no valid price today says so. It never falls back to 0.
- A check that cannot run (missing `node_modules`) is a failed check with the install command, never a skipped one.
