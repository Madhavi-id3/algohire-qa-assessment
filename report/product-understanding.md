# Product Understanding — Shady Meadows B&B

## 1. Product Overview

Shady Meadows B&B is a hotel booking demonstration website. Visitors can explore available rooms, view room information, make booking enquiries and contact the property. An administrative interface is also provided.

## 2. User Types

| User Type | Goals | Main Activities |
|---|---|---|
| Potential Guest | Explore accommodation options | Browse rooms, compare room types and prices, check amenities |
| Existing / Returning Guest | Make or enquire about a reservation | Select a room, enter personal details and submit a booking |
| Administrator | Access and manage hotel information | Authenticate through the admin interface and access the front page or administrative functions |

## 3. Main User Workflows

### Workflow 1: Browse Rooms
1. Open the website.
2. Navigate to the Rooms section.
3. Review room types, images and details.
4. Compare available accommodation options.

### Workflow 2: Make a Booking
1. Select a room.
2. Choose the booking option.
3. Enter guest details.
4. Submit the booking information.
5. Verify the resulting confirmation or response.

### Workflow 3: Contact the Property
1. Navigate to the Contact section.
2. Enter contact information and message.
3. Submit the form.
4. Verify the submission response.

### Workflow 4: Administrator Access
1. Open the Admin section.
2. Enter administrator credentials.
3. Submit the login form.
4. Verify successful authentication or appropriate rejection of invalid credentials.

**Exploration limitation:** Authenticated administrative workflows were not fully tested because valid administrator credentials were not available.

## 4. Top Five Product Risks

| Risk | Potential Impact | Priority |
|---|---|---|
| Double booking of the same room for overlapping dates | Two guests may be assigned the same room | P0 |
| Incorrect booking date validation | Invalid or impossible reservations may be accepted | P0 |
| Inconsistent room availability or listing information | Guests may make decisions using unreliable information | P1 |
| Incorrect pricing or payment information | Financial loss and customer disputes | P1 |
| Booking form or submission failures | Guests may be unable to complete reservations | P1 |

## 5. Assumptions

- Guests should be able to browse room information without logging in.
- Booking dates should follow valid chronological order.
- A room should not have overlapping confirmed reservations.
- Room prices should be valid and consistent.
- Administrative functionality should require authentication.
- Form submissions should provide clear success or error feedback.

These are testing assumptions and should be confirmed with the product owner.

## 6. Questions for the Product Owner

1. Can guests book multiple rooms in a single reservation?
2. How should the system handle two users attempting to book the same room simultaneously?
3. Are same-day check-in and check-out reservations permitted?
4. What is the expected cancellation and refund policy?
5. Should room availability update immediately after a booking is confirmed?
6. What are the supported booking date limits?
7. Which roles and permissions are available to administrators?

## 7. Initial Testing Priorities

Based on the product workflows and potential customer impact, testing should prioritize:

1. Room availability and booking conflicts.
2. Booking date and guest-input validation.
3. Price calculation and payment consistency.
4. Booking submission and confirmation.
5. Authentication and access control.

## Conclusion

The main business objective is to allow guests to find and reserve accommodation reliably. Testing should therefore focus on booking correctness, room availability, data integrity, payment accuracy and a consistent user experience.