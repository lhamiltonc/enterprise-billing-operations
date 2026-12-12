# Billing engineering escalation

AI-assisted portfolio example; fictional data.

Record severity, customer impact, invoice and event references, UTC timestamps, expected and observed behavior, reproducibility, sanitized evidence, attempted mitigations and next owner. Exclude secrets and payment credentials.

## Example
INV-1001 is open after a successful processor event. Expected: invoice reflects reconciled payment. Observed: invoice remains open. Impact: one fictional account; broader scope unknown. Check webhook delivery and reconciliation logs; assign billing engineering if the mismatch persists. Do not initiate a duplicate charge. Confirm resolution and communicate findings before closure.
