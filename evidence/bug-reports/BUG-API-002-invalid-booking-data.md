# BUG-API-002: API Accepts Invalid Booking Field Values

**Environment:** Restful Booker API  
**Endpoint:** POST `/booking`  
**Severity:** Medium  
**Priority:** P1  
**Category:** API Validation

### Preconditions
Restful Booker API is accessible.

### Steps to Reproduce
1. Open Postman.
2. Send POST `/booking`.
3. Set Content-Type to `application/json`.
4. Submit a booking with an empty first name and last name, a non-numeric total price, and an invalid check-in date.
5. Inspect the response.

### Test Data
```json
{
  "firstname": "",
  "lastname": "",
  "totalprice": "invalid",
  "depositpaid": true,
  "bookingdates": {
    "checkin": "invalid-date",
    "checkout": "2027-01-15"
  },
  "additionalneeds": "Breakfast"
}
```

### Actual Result
- HTTP 200 OK.
- Empty names were accepted.
- Invalid total price was represented as `null`.
- Invalid check-in date was represented as `0NaN-aN-aN`.

### Expected Result
The API should validate the booking fields and reject invalid numeric and date values with an appropriate 4xx response and useful validation details.

### Impact
Clients may receive a success response for malformed booking data, making it difficult to determine whether the submitted booking is valid.

### Evidence
- Postman Request 11 response screenshot.
- `API-documentation-comparison.md`.

### Limitation
A subsequent GET request for booking ID 4570 returned 404. Persistence of the malformed booking could not be confirmed.