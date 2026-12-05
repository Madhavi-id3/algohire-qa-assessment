
# BUG-DB-001: Same room has overlapping confirmed bookings

**Severity:** Critical  
**Priority:** P0 – Immediate investigation  
**Area:** Booking / Database integrity  
**Environment:** PostgreSQL – Supplied AlgoHire assessment dataset

## Description

Two bookings for room ID 1 are both marked as confirmed, even though their reservation dates overlap. This creates a double-booking condition.

## Preconditions

- PostgreSQL assessment dataset is loaded.
- Room ID 1 exists.
- Both bookings have confirmed status.

## Steps to Reproduce

1. Execute the SQL query that identifies overlapping confirmed bookings.
2. Filter records by room ID 1.
3. Compare booking IDs 1 and 2.
4. Observe their check-in and checkout dates.

## Test Data

| Field | Booking 1 | Booking 2 |
|---|---|---|
| Booking ID | 1 | 2 |
| Room ID | 1 | 1 |
| Check-in | 2026-03-10 | 2026-03-12 |
| Checkout | 2026-03-14 | 2026-03-15 |
| Status | confirmed | confirmed |

## Expected Result

The system should prevent two confirmed reservations for the same room from having overlapping stay dates.

## Actual Result

Both bookings are confirmed and overlap for two nights: March 12 and March 13, 2026.

## Impact

A room could be assigned to multiple guests for the same dates, resulting in failed check-ins, customer dissatisfaction, refunds, and operational disruption.

## Recommendation

Enforce reservation-overlap protection at the database and application levels. Use transactional booking logic and a PostgreSQL exclusion constraint where appropriate.

## Evidence

- SQL audit query: `sql/queries.sql` – A5
- Observed result: Room ID 1, booking IDs 1 and 2.

## Limitation

This issue is confirmed in the supplied assessment dataset. It has not been independently reproduced against the live website or production database.
