# EXP-002: Restful Booker API Exploratory Testing

**Application:** Restful Booker API  
**Base URL:** https://restful-booker.herokuapp.com  
**Area:** API / Authentication / Booking Management  
**Tool:** Postman  
**Session type:** Exploratory testing

## 1. Charter

Explore the booking API to understand its behaviour under valid, invalid and unauthorized requests. Investigate booking creation, retrieval, updates, deletion, input validation and response formats.

## 2. Test Activities and Observations

| Test ID | Activity | Actual Observation |
|---|---|---|
| EXP-002-01 | Generate authentication token with valid credentials | HTTP 200; token received. |
| EXP-002-02 | Generate token with invalid credentials | HTTP 200 with `Bad credentials` response. |
| EXP-002-03 | Create booking with valid data | HTTP 200; booking ID returned. |
| EXP-002-04 | Retrieve existing booking | HTTP 200; booking details returned. |
| EXP-002-05 | Update booking using authentication token | HTTP 200; updated details verified. |
| EXP-002-06 | Partially update a booking | HTTP 200; selected field updated and other fields retained. |
| EXP-002-07 | Delete booking | HTTP 201 observed. |
| EXP-002-08 | Retrieve deleted booking | HTTP 404 observed. |
| EXP-002-09 | Retrieve nonexistent booking | HTTP 404 observed. |
| EXP-002-10 | Update booking without authentication token | HTTP 403 observed. |
| EXP-002-11 | Create booking with invalid data | HTTP 200; malformed values were accepted in the response. |
| EXP-002-12 | Retrieve booking created with invalid data | HTTP 404 observed; persistence was not confirmed. |
| EXP-002-13 | Search bookings by first name | HTTP 200 with an empty array for the tested search. |
| EXP-002-14 | Create booking with reversed dates | HTTP 200; reversed dates were returned. |
| EXP-002-15 | Retrieve reversed-date booking | HTTP 200; reversed dates were retained. |
| EXP-002-16 | Request booking in XML format | HTTP 200; XML response returned. |
| EXP-002-17 | Request booking in JSON format | HTTP 200; JSON response returned. |

## 3. Key Findings

### Finding 1: Invalid Booking Data Accepted

A booking request containing an invalid price value and malformed check-in date received HTTP 200.

The response represented the invalid price as `null` and the malformed date as `0NaN-aN-aN`.

A subsequent GET request returned HTTP 404, so persistence was not confirmed.

### Finding 2: Reversed Booking Dates Accepted

A booking was created with:
- Check-in: `2027-03-15`
- Checkout: `2027-03-10`

The API returned HTTP 200, and a subsequent GET request confirmed that the reversed dates were retained.

### Finding 3: Authentication Behaviour

- Valid authentication credentials returned a token.
- Invalid credentials returned HTTP 200 with a `Bad credentials` message.
- An update request without a token returned HTTP 403.

### Finding 4: Response Format Behaviour

The API returned XML when XML was requested and JSON when JSON was requested.

The observed XML response used `text/html; charset=utf-8`, while JSON used `application/json; charset=utf-8`.

This was recorded as an observation for further contract review, not automatically classified as a defect.

## 4. Coverage and Limitations

**Explored:**
- Authentication.
- Booking creation and retrieval.
- Full and partial updates.
- Booking deletion.
- Invalid booking data.
- Reversed booking dates.
- Missing authentication.
- XML and JSON response formats.

**Limitations:**
- The demo API may reset its data, so booking IDs can become unavailable.
- Persistence of the malformed-data booking was not confirmed.
- The live website database was not directly accessible.
- No production credentials or sensitive data were used.

## 5. Testing Heuristics

- Error guessing: malformed dates and invalid price values.
- Negative testing: invalid authentication and nonexistent booking IDs.
- Boundary testing: reversed booking dates.
- State transition testing: create, retrieve, update and delete.
- Contract testing: response formats and content types.
- Authorization testing: update without a token.

## 6. Evidence

API request and response screenshots are stored in `evidence/api/`.

The exported Postman collection is stored at:
- `api/algohire-api-collection.json`

The secret-free environment example is stored at:
- `api/algohire-environment.example.json`

Documentation comparison notes are stored in `evidence/api/`.

## 7. Conclusion

The API supported the main booking operations and authentication workflow during testing. However, the acceptance of malformed booking values and reversed dates indicates potential validation gaps. These findings should be investigated and addressed to improve booking data integrity.