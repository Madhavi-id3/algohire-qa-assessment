# API Documentation vs Actual Behavior

**API:** Restful Booker  
**Endpoint:** `POST /booking`  
**Evidence:** Request 11 – Create Booking With Invalid Data  
**Observed HTTP status:** 200 OK

| Field | Documented expectation | Actual observation |
|---|---|---|
| firstname | Required string | Empty string accepted |
| lastname | Required string | Empty string accepted |
| totalprice | Required number | Invalid string accepted; response contained `null` |
| bookingdates.checkin | Required date | Invalid date accepted; response contained `0NaN-aN-aN` |

**Assessment:** The API response indicates insufficient server-side validation for required values, numeric data types, and date formats.

**Persistence limitation:** A subsequent GET for booking ID 4570 returned 404. Persistence of the malformed booking could not be confirmed.

**Evidence:** `evidence/api/` – screenshot of Request 11 response.





## Finding 2: Reversed booking dates accepted and persisted

**Endpoint:** POST /booking

**Test input:**
- Check-in: 2027-03-15
- Checkout: 2027-03-10

**Expected:** Reject the booking because checkout is earlier than check-in.

**Actual:**
- POST returned HTTP 200.
- Booking ID 955 was generated.
- GET /booking/955 returned HTTP 200.
- The reversed dates remained in the response.

**Evidence:**
- API-017-reversed-booking-dates.png
- API-018-reversed-date-persistence.png

**Conclusion:** The API does not enforce the booking date-range validation expected for a valid reservation.

**Limitation:** This finding is based on observed API behavior. Confirm the exact documented validation contract before describing it as a formal documentation mismatch.
