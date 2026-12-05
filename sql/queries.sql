
-- ALGohire QA Assessment
-- Part 5: Required SQL Queries
-- Database: PostgreSQL

-- Q1: Every room, confirmed booking count, and total booked value.
SELECT
    r.id AS room_id,
    r.room_number,
    r.room_type,
    COUNT(b.id) AS confirmed_bookings,
    COALESCE(SUM(b.totalprice), 0) AS total_booked_value
FROM rooms r
LEFT JOIN bookings b
    ON r.id = b.room_id
    AND LOWER(b.status) = 'confirmed'
GROUP BY r.id, r.room_number, r.room_type
ORDER BY r.id;


-- Q2: Guests with more than one booking.
SELECT
    g.id AS guest_id,
    g.firstname,
    g.lastname,
    COUNT(b.id) AS booking_count
FROM guests g
JOIN bookings b ON g.id = b.guest_id
GROUP BY g.id, g.firstname, g.lastname
HAVING COUNT(b.id) > 1
ORDER BY g.id;


-- Q3: Rooms available for every night from March 12
-- through the morning of March 14, 2026.
SELECT
    r.id AS room_id,
    r.room_number,
    r.room_type
FROM rooms r
WHERE NOT EXISTS (
    SELECT 1
    FROM bookings b
    WHERE b.room_id = r.id
      AND LOWER(b.status) = 'confirmed'
      AND b.checkin < DATE '2026-03-14'
      AND b.checkout > DATE '2026-03-12'
)
ORDER BY r.id;


-- Q4: Nights booked per room during March 2026.
SELECT
    r.id AS room_id,
    r.room_number,
    r.room_type,
    COALESCE(
        SUM(
            CASE
                WHEN b.id IS NOT NULL THEN
                    GREATEST(
                        0,
                        LEAST(b.checkout, DATE '2026-04-01')
                        - GREATEST(b.checkin, DATE '2026-03-01')
                    )
                ELSE 0
            END
        ),
        0
    ) AS nights_booked
FROM rooms r
LEFT JOIN bookings b
    ON r.id = b.room_id
    AND LOWER(b.status) = 'confirmed'
    AND b.checkin < DATE '2026-04-01'
    AND b.checkout > DATE '2026-03-01'
GROUP BY r.id, r.room_number, r.room_type
ORDER BY r.id;







-- ==========================================
-- DATA QUALITY AUDIT QUERIES
-- ==========================================

-- A1: Duplicate room numbers
SELECT room_number, COUNT(*) AS occurrences,
       STRING_AGG(id::TEXT, ', ') AS room_ids
FROM rooms
GROUP BY room_number
HAVING COUNT(*) > 1;


-- A2: Missing or non-positive room prices
SELECT id, room_number, room_type, price_per_night
FROM rooms
WHERE price_per_night IS NULL OR price_per_night <= 0;


-- A3: Invalid booking dates
SELECT id, room_id, guest_id, checkin, checkout, status
FROM bookings
WHERE checkin IS NULL
   OR checkout IS NULL
   OR checkout <= checkin;


-- A4: Bookings referencing nonexistent rooms or guests
SELECT b.id AS booking_id, b.room_id, b.guest_id
FROM bookings b
LEFT JOIN rooms r ON b.room_id = r.id
LEFT JOIN guests g ON b.guest_id = g.id
WHERE r.id IS NULL OR g.id IS NULL;


-- A5: Overlapping confirmed bookings
SELECT b1.room_id, b1.id AS booking_1, b2.id AS booking_2,
       b1.checkin AS booking_1_checkin,
       b1.checkout AS booking_1_checkout,
       b2.checkin AS booking_2_checkin,
       b2.checkout AS booking_2_checkout
FROM bookings b1
JOIN bookings b2
  ON b1.room_id = b2.room_id
 AND b1.id < b2.id
WHERE LOWER(b1.status) = 'confirmed'
  AND LOWER(b2.status) = 'confirmed'
  AND b1.checkin < b2.checkout
  AND b2.checkin < b1.checkout;


-- A6: Duplicate guest emails (case-insensitive)
SELECT LOWER(TRIM(email)) AS normalized_email,
       COUNT(*) AS occurrences,
       STRING_AGG(id::TEXT, ', ') AS guest_ids
FROM guests
WHERE email IS NOT NULL
GROUP BY LOWER(TRIM(email))
HAVING COUNT(*) > 1;


-- A7: Invalid email format (basic screening)
SELECT id, firstname, lastname, email
FROM guests
WHERE email IS NULL
   OR email NOT LIKE '%_@_%._%';


-- A8: Orphan payments and captured overpayments
SELECT p.id AS payment_id, p.booking_id,
       p.amount, b.totalprice, p.status
FROM payments p
LEFT JOIN bookings b ON p.booking_id = b.id
WHERE b.id IS NULL
   OR (p.status = 'captured' AND p.amount > b.totalprice);


-- A9: Duplicate captured payments
SELECT booking_id, amount, status, COUNT(*) AS payment_count,
       STRING_AGG(id::TEXT, ', ') AS payment_ids
FROM payments
WHERE status = 'captured'
GROUP BY booking_id, amount, status
HAVING COUNT(*) > 1;


-- A10: Deposit marked paid despite failed payment
SELECT b.id AS booking_id, b.depositpaid,
       p.id AS payment_id, p.amount, p.status AS payment_status
FROM bookings b
JOIN payments p ON b.id = p.booking_id
WHERE b.depositpaid = TRUE
  AND p.status = 'failed';


-- A11: Messages referencing nonexistent guests
SELECT m.id AS message_id, m.guest_id, m.subject
FROM messages m
LEFT JOIN guests g ON m.guest_id = g.id
WHERE g.id IS NULL;
