# API Test Automation

## Overview
Automated API validation for the Restful Booker application using Postman.

## Tool
- Postman
- JavaScript test scripts
- Postman Collection Runner

## Automated Test Coverage
The collection contains 20 API requests with post-response assertions.

Coverage includes:
- Authentication and token generation
- Booking creation and retrieval
- Full and partial booking updates
- Booking deletion
- Invalid booking IDs
- Invalid authentication
- Missing authentication
- Invalid booking data
- Reversed booking dates
- JSON and XML response validation

## Automation Features
- HTTP status code validation
- Response body validation
- Booking ID validation
- Environment variable handling
- Token extraction and reuse
- Booking ID extraction and reuse
- Chained API request execution

## How to Execute
1. Open Postman.
2. Select the `AlgoHire - Restful Booker API Testing` collection.
3. Select the `AlgoHire - QA` environment.
4. Open Collection Runner.
5. Run the collection in the intended request order.
6. Review the test results and assertion status.

## Test Data and Security
- Base URL is stored in an environment variable.
- Authentication token and booking ID are managed through environment variables.
- Exported environment example contains no active credentials.

## Evidence
API screenshots and request/response evidence are stored in the `evidence/api/` directory.
