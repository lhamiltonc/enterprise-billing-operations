# Payment investigation playbook

AI-assisted portfolio demonstration using fictional scenarios; not employer documentation.

## Triage
Confirm account and invoice identifiers through approved authentication channels. Record expected versus actual amount, currency, invoice status and timestamps. Never collect full card numbers or security codes.

## Investigation
1. Compare invoice status with payment processor events and subscription state.
2. Distinguish declined payments, pending settlement, duplicate attempts and missing webhook events.
3. Check event identifiers and idempotency keys before recommending a retry. Do not retry an unsettled payment blindly.
4. For usage disputes, reconcile metered events against the applicable billing period, pricing version and credits.
5. Escalate discrepancies with sanitized evidence, reproduction steps, impact and expected behavior.

## Example
Fictional invoice INV-1001 remains open despite a successful payment event. Verify event delivery, settlement state and invoice linkage; escalate to billing engineering if reconciliation fails. Avoid promising refunds or adjustments before authorization.

## Closure
Document findings, communicate next steps, verify corrected invoice state and capture recurring patterns for workflow improvement.
