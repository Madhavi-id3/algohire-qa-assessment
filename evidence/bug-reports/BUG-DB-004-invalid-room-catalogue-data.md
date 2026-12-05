# BUG-DB-004: Duplicate Room Number and Invalid Room Prices

**Environment:** Supplied PostgreSQL assessment dataset  
**Category:** Database / Data Integrity  
**Severity:** Medium (proposed)  
**Priority:** P1 (proposed)

### Description
The rooms table contains a duplicate room number and invalid room prices.

### Evidence
From SQL audit queries A1 and A2:

1. Room ID 1 and Room ID 6 both have room number `101`.
2. Room ID 5 (room number `202`) has a NULL price per night.
3. Room ID 7 (room number `203`) has a price per night of `0`.

### Steps to Reproduce
1. Load the supplied assessment dataset in PostgreSQL.
2. Run audit queries A1 and A2 from `sql/queries.sql`.
3. Inspect the returned room records.

### Actual Result
The database contains duplicate room identifiers at the business level and missing or non-positive room prices.

### Expected Result
- Each room number should be unique.
- Every active room should have a valid, positive price per night.

### Impact
Duplicate room numbers may confuse room identification and booking operations. Missing or zero prices may lead to incorrect booking totals and unreliable revenue reports.

### Recommendation
- Add a UNIQUE constraint on `rooms.room_number`.
- Add a NOT NULL constraint on `price_per_night`.
- Add a CHECK constraint requiring `price_per_night > 0`.
- Correct existing invalid records before applying constraints.

### Evidence Source
- `sql/data-audit.md`
- Audit queries A1 and A2 in `sql/queries.sql`

**Note:** These findings are from the fictional assessment dataset, not confirmed issues in the live application.