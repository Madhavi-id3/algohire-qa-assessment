
# Part 5 – Database Data Quality Audit

Database: PostgreSQL  
Dataset: AlgoHire QA Assessment

## 1. Audit Findings

| ID | Area | Finding | Evidence |
|---|---|---|---|
| DB-01 | Rooms | Duplicate room number 101 (IDs 1, 6) | A1 |
| DB-02 | Rooms | Room 202 has NULL price | A2 |
| DB-03 | Rooms | Room 203 has zero price | A2 |
| DB-04 | Guests | Duplicate normalized email for guest IDs 1, 4 | A6 |
| DB-05 | Guests | Guest 5 has malformed email | A7 |
| DB-06 | Bookings | Booking 3 has checkout before check-in | A3 |
| DB-07 | Bookings | Booking 4 has same-day check-in and checkout | A3 |
| DB-08 | Bookings | Booking 6 references nonexistent room 9 | A4 |
| DB-09 | Bookings | Booking 7 references nonexistent guest 42 | A4 |
| DB-10 | Bookings | Bookings 1 and 2 overlap for room 1 | A5 |
| DB-11 | Payments | Payment 5 exceeds booking 8 total by 4000 | A8 |
| DB-12 | Payments | Payment 7 references nonexistent booking 15 | A8 |
| DB-13 | Payments | Booking 2 has duplicate captured payments | A9 |
| DB-14 | Payments | Booking 11 marked deposit paid despite failed payment | A10 |
| DB-15 | Messages | Message 3 references nonexistent guest 99 | A11 |

## 2. Potential Impact

- Duplicate room numbers can cause room identification errors.
- Missing or invalid prices can affect booking totals.
- Invalid dates can produce incorrect availability and billing.
- Orphan references can break booking history and reporting.
- Overlapping confirmed bookings can cause double booking.
- Duplicate or excessive payments can cause financial loss.
- Failed payments marked as paid can produce incorrect booking status.
- Orphan messages can prevent customer enquiries from being associated with guests.

## 3. Recommended Database Safeguards

- UNIQUE constraint on normalized room numbers.
- NOT NULL and CHECK constraints on room prices.
- CHECK constraint requiring checkout > checkin.
- Foreign keys for booking room_id and guest_id.
- Foreign keys for booking guest_id, payment booking_id, and message guest_id.
- Unique normalized guest email.
- Payment idempotency or transaction reference to prevent duplicate charges.
- Payment reconciliation before setting depositpaid to TRUE.
- Prevent overlapping confirmed reservations using PostgreSQL exclusion constraints or transactional booking logic.

## 4. Important Limitation

These findings are based on the supplied fictional dataset. They establish data-quality problems in the dataset, not proof that the live website or API has the same database defects.

The API validation tests are documented separately.
