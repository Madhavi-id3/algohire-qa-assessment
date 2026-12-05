# Website-to-API Comparison

## Objective
Compare a booking submitted through the website with the corresponding API request replayed through Postman.

## 1. Website Request

- Endpoint: `POST https://automationintesting.online/ui-api/booking`
- Status code: 201 Created
- Booking ID: 5
- Room ID: 1
- Check-in: 2026-12-05
- Checkout: 2026-12-06

The website request included firstname, lastname, email, phone, depositpaid, roomid and bookingdates.

## 2. Postman Replay

The same endpoint and request structure were reproduced in Postman using different test data.

- Endpoint: `POST https://automationintesting.online/ui-api/booking`
- Status code: 201 Created
- Booking ID: 64
- Room ID: 1
- Check-in: 2026-12-08
- Checkout: 2026-12-09
- Test guest: Postman ReplayTest

## 3. Comparison Findings

1. The website booking request was successfully captured in Chrome DevTools.
2. The request was successfully replayed using Postman.
3. Both requests returned HTTP 201 Created.
4. Both responses contained booking ID, room ID, guest names, deposit status and booking dates.
5. Email and phone were present in both request payloads but absent from both response bodies.

## 4. Conclusion

The website booking endpoint was successfully reproduced in Postman. The endpoint accepted a second booking with different test data and returned HTTP 201.

The omission of email and phone from the response is recorded as an observation. Further investigation would be required to determine whether these fields are intentionally excluded or not stored.

## Evidence

- Original website request and response: Chrome DevTools Network.
- Replayed request and response: Postman.

