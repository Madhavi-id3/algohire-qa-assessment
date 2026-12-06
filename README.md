# Algohire Technologies – QA Engineer Take-Home Assessment

## Project Overview

This repository contains my end-to-end QA assessment for the Algohire Technologies QA Engineer position.

The objective was to evaluate a hotel booking application through exploratory testing, functional test design, API testing, database validation, defect reporting and test strategy development.

The assessment focuses on identifying functional issues, validating application behaviour and assessing data integrity.

## Applications Under Test

| Component | URL / Details |
|---|---|
| Website | https://automationintesting.online/ |
| REST API | https://restful-booker.herokuapp.com/ |
| API Documentation | https://restful-booker.herokuapp.com/apidoc/index.html |
| Database | PostgreSQL practice dataset supplied with the assessment |

## Testing Scope

The assessment covers:

- Product understanding and user workflow analysis.
- Exploratory testing of public website, admin interface and API.
- Functional, negative, edge-case and integration test design.
- REST API testing using Postman.
- Authentication and authorization validation.
- SQL queries and database integrity audits.
- Defect identification, documentation and prioritization.
- Risk-based test strategy and release recommendations.

## Repository Structure

| Folder | Contents |
|---|---|
| `report/` | Product understanding and test strategy documentation |
| `test-cases/` | Website test cases and coverage summary |
| `api/` | Postman collection and secret-free environment template |
| `sql/` | Required SQL queries and database audit findings |
| `evidence/exploratory/` | Exploratory testing reports and screenshots |
| `evidence/api/` | API request and response screenshots and documentation |
| `evidence/bug-reports/` | Documented defects and data-integrity findings |
| `evidence/database/` | Database-related supporting evidence |
| `automation/` | Automation scripts and supporting documentation |

## Key Testing Activities and Findings

### 1. Exploratory Testing
- Explored public room browsing and booking workflows.
- Tested booking form validation for empty fields, invalid email and invalid phone inputs.
- Observed changes in room listings and image availability across refreshes.
- Explored the admin login interface and navigation.
- Investigated API booking operations and authentication behaviour.

### 2. Website Test Case Design
- Designed 40 website test cases.
- Covered UI, UX, functional, negative/edge, integration and non-functional testing.
- Identified 8 potential automation candidates.

### 3. API Testing
- Tested authentication and booking CRUD operations.
- Tested full and partial booking updates.
- Tested invalid authentication and unauthorized requests.
- Investigated malformed booking data and reversed booking dates.
- Compared XML and JSON response formats.

### 4. Database Testing
- Created SQL queries for room bookings, guest booking counts, availability and monthly room occupancy.
- Audited the supplied dataset for duplicate records, invalid dates, orphan references, overlapping bookings and payment inconsistencies.

### 5. Defect Reporting
Documented findings with reproduction steps, actual and expected results, severity, priority and supporting evidence.

## Test Environment

- Operating System: Windows
- Browser: Google Chrome
- API Testing Tool: Postman
- Database: PostgreSQL
- Database Query Environment: DB Fiddle
- Version Control: Git and GitHub

## Execution Evidence

Screenshots, API responses, exploratory notes and SQL audit documentation are organized in the `evidence/` directory.

The test case workbook contains designed test cases; it should not be interpreted as evidence that all 40 cases were executed.

## Walkthrough Video

Video walkthrough: https://drive.google.com/file/d/1NCaJPMbC4YgGAVZgxn6VnZMkJnhDhlZQ/view?usp=sharing

The walkthrough will demonstrate the API booking workflow, selected assertions and an important observed issue.

## AI Tool Disclosure

AI tools were used to assist with test planning, technical explanations, SQL and API guidance, and documentation preparation. Testing observations and reported results are based on the activities performed during the assessment. Final deliverables and evidence should be reviewed before submission.
