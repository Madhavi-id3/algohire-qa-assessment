# BUG-DB-003: Inconsistent Payment Records and Booking Payment Status

**Environment:** Supplied PostgreSQL assessment dataset  
**Category:** Database / Financial Data Integrity  
**Severity:** High (proposed)  
**Priority:** P1 (proposed)

### Description
The payments table contains multiple financial data inconsistencies involving overpayments, duplicate captured payments, orphan payment records and booking payment status.

### Evidence
From SQL audit queries A8, A9 and A10:

1. Payment ID 5 records a captured payment of 25,000 for Booking ID 8, whose booking total is 21,000 — an excess of 4,000.
2. Booking ID 2 has two captured payment records of 7,500 each.
3. Payment ID 7 references Booking ID 15, which does not exist.
4. Booking ID 11 has `depositpaid = TRUE`, although its associated payment record (Payment ID 8) has status `failed`.

### Steps to Reproduce
1. Load the supplied assessment dataset in PostgreSQL.
2. Run audit queries A8, A9 and A10 from `sql/queries.sql`.
3. Inspect the returned payment and booking records.

### Actual Result
The dataset contains inconsistent payment amounts, duplicate captured payments, an orphan payment and a mismatch between booking deposit status and payment status.

### Expected Result
- Captured payment totals should be consistent with the booking amount and payment rules.
- Duplicate captured payments should be prevented or handled safely.
- Every payment should reference an existing booking.
- Booking payment status should accurately reflect the payment records.

### Impact
These inconsistencies may cause incorrect financial reports, inaccurate booking payment status and potential reconciliation problems.

### Recommendation
Introduce foreign-key constraints, payment reconciliation checks, duplicate-payment prevention through idempotency controls, and validation that keeps booking payment status consistent with payment outcomes.

### Evidence Source
- `sql/data-audit.md`
- Audit queries A8, A9 and A10 in `sql/queries.sql`

**Note:** These findings are from the fictional assessment dataset, not confirmed issues in the live application.