# Test what a buyer would notice

A test follows one thing a person does and checks what they would see: a status, a stored row, an email, an amount.

- Add a test when something could break without anyone noticing: prices, capacity, payments, who may see which ticket. A bug fix gets one test that fails without the fix.
- No test for copy, layout or framework glue.
- Write the expected value in the test. If the test imports it from the code it checks, both can be wrong together.
- Set up the data inside the test, so it can be read from top to bottom.
- Production code has nothing that exists only for tests: no `if (isTest)`, no exports or routes only a test uses.

## Example

`expect(quote(distance, prices, 2, new Date('2027-03-01')).total).toBe(5000)` fails when the pricing is wrong. Comparing it with `2 * prices[0].amountCents` repeats the code and can pass with the wrong price.
