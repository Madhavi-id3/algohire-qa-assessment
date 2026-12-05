# EXP-003: Admin Interface Exploratory Testing

**Application:** Shady Meadows B&B  
**URL:** https://automationintesting.online/#/admin  
**Area:** Admin interface  
**Session type:** Exploratory testing

## 1. Charter

Explore the administrator interface, inspect the login behaviour, verify navigation and check how the application handles invalid authentication attempts.

## 2. Test Activities and Observations

| Test ID | Activity | Actual Observation |
|---|---|---|
| EXP-003-01 | Open Admin section | Admin login page displayed. |
| EXP-003-02 | Inspect login page | Username and password fields and Login button were visible. |
| EXP-003-03 | Submit empty credentials | Application displayed an invalid credentials message. |
| EXP-003-04 | Inspect Front Page navigation | Front Page navigation was available. |
| EXP-003-05 | Select Front Page | Navigation worked. |
| EXP-003-06 | Inspect Logout option | Logout option was visible on the interface. |

## 3. Key Observations

- Admin interface was accessible from the public website.
- Login form displayed username and password fields.
- Empty credentials were rejected.
- Front Page navigation worked.
- Valid administrator credentials were not available for further testing.

## 4. Potential Risks

- Incorrect authentication handling could allow unauthorized access.
- Insufficient authorization checks could expose administrative functions.
- Unclear login errors could make troubleshooting difficult.

These are risks to investigate, not confirmed defects.

## 5. Coverage and Limitations

**Explored:**
- Admin login page.
- Empty credential validation.
- Front Page navigation.
- Visible Logout option.

**Not explored:**
- Successful administrator login.
- Authenticated room management.
- Booking management.
- Message management.
- Logout behaviour after an authenticated session.
- Role-based access control.

**Reason:** Valid administrator credentials were not provided.

## 6. Testing Heuristics

- Error guessing: empty login credentials.
- Negative testing: invalid authentication attempt.
- Navigation testing: Front Page navigation.
- Security-oriented exploration: authentication and access-control considerations.

## 7. Evidence

Store available screenshots in `evidence/exploratory/`.

Suggested evidence names:
- `EXP-003-admin-login-page.png`
- `EXP-003-empty-login-error.png`
- `EXP-003-front-page-navigation.png`

## 8. Conclusion

The publicly accessible admin login interface and basic navigation were explored. Empty credentials were rejected as expected. Further testing of authenticated administrative functionality requires valid credentials.
