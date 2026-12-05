# BUG-API-001: API accepts and persists bookings with reversed dates

**Severity:** High  
**Priority:** P1  
**Area:** API – Booking validation  
**Endpoint:** `POST /booking`  
**Environment:** Restful Booker public demo API

## Description

The booking API accepts a booking where the checkout date is earlier than the check-in date. It returns HTTP 200 and a booking ID. A subsequent GET request confirms that the invalid booking is retrievable.

## Steps to Reproduce

1. Send a POST request to `/booking`.
2. Provide a valid guest name and price.
3. Set check-in to `2027-03-15`.
4. Set checkout to `2027-03-10`.
5. Observe the creation response.
6. Send GET `/booking/955`.

## Test Data

```json
{
  "firstname": "Date",
  "lastname": "ValidationTest",
  "totalprice": 1500,
  "depositpaid": true,
  "bookingdates": {
    "checkin": "2027-03-15",
    "checkout": "2027-03-10"
  },
  "additionalneeds": "Breakfast"
}
```

## Expected Result

The API should reject the booking because checkout must be later than check-in. It should return an appropriate validation error and should not persist the invalid booking.

## Actual Result

- POST returned HTTP 200.
- Booking ID 955 was returned.
- GET `/booking/955` returned HTTP 200.
- The reversed dates were retained in the booking response.

## Impact

Invalid bookings can corrupt reservation data, produce incorrect availability calculations, and create billing or operational inconsistencies.

## Evidence

- `evidence/api/API-017-reversed-booking-dates.png`
- `evidence/api/API-018-reversed-date-persistence.png`

## Recommendation

Implement server-side date-range validation before creating a booking. Enforce `checkout > checkin` and reject invalid requests with a suitable 4xx response.
