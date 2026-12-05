# API Finding: Incorrect Content-Type Header for XML Response

**API:** Restful Booker  
**Endpoint:** `GET /booking/{bookingid}`  
**Booking ID:** 1785

### Test steps
1. Create a valid booking.
2. Send GET `/booking/1785` with `Accept: application/xml`.
3. Inspect the response status, body and headers.
4. Repeat with `Accept: application/json`.

### Actual result

**XML request:**
- Status: 200 OK
- Response body: XML
- Content-Type: `text/html; charset=utf-8`

**JSON request:**
- Status: 200 OK
- Response body: JSON
- Content-Type: `application/json; charset=utf-8`

### Expected result
The XML response should declare an XML media type, such as `application/xml` or `text/xml`, consistent with its response body.

### Impact
Clients that use the Content-Type header to identify and parse XML responses may handle the response incorrectly.

### Classification
- Type: API / Response header
- Severity: Medium (proposed)
- Priority: P2 (proposed)

### Evidence
Capture the XML and JSON response bodies and their respective response headers in Postman.

**Note:** Verify the API documentation's stated XML response format before describing this as a confirmed documentation violation.