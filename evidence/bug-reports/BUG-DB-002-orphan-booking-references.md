# BUG-DB-002: Bookings Reference Non-Existent Rooms and Guests

**Environment:** Supplied PostgreSQL assessment dataset  
**Category:** Database / Data Integrity  
**Severity:** High (proposed)  
**Priority:** P1 (proposed)

### Description
The bookings table contains records that reference room IDs or guest IDs that do not exist in their respective parent tables.

### Evidence
From SQL data audit:

- Booking ID 6 references room ID 9, which does not exist in the rooms table.
- Booking ID 7 references guest ID 42, which does not exist in the guests table.

### Steps to Reproduce
1. Load the supplied assessment dataset in PostgreSQL.
2. Run audit query A4 from `sql/queries.sql`.
3. Inspect the returned booking records.
4. Verify the referenced room and guest IDs against their respective tables.

### Actual Result
The database contains bookings with invalid room and guest references.

### Expected Result
Every booking should reference an existing room and an existing guest. Foreign-key constraints should prevent invalid references.

### Impact
These records can cause incorrect booking displays, missing guest or room details, and unreliable reports.

### Recommendation
Add foreign-key constraints:

- `bookings.room_id` → `rooms.id`
- `bookings.guest_id` → `guests.id`

Validate and resolve existing orphan records before applying the constraints.

### Evidence Source
- `sql/data-audit.md`
- Audit query A4 in `sql/queries.sql`

**Note:** This finding is based on the fictional dataset supplied for the assessment, not a confirmed issue in the live website.