# BUG-WEB-001: Room Listings Change Unexpectedly Across Navigation and Refresh

**Environment:** https://automationintesting.online/  
**Category:** Functional / UI / Data consistency  
**Severity:** Medium (proposed)  
**Priority:** P1 (proposed)

### Preconditions
- Website is accessible.
- Browser DevTools Network tab is available.

### Steps to Reproduce
1. Open the website.
2. Navigate to the Rooms section and record the displayed room cards.
3. Navigate to the Booking section.
4. Click Book Now.
5. Compare the displayed rooms with the earlier listing.
6. Refresh the page several times and record the results.
7. Compare the room API responses across these actions.

### Actual Observation
- The number of displayed rooms changed between observations.
- Room types varied, including Single, Double, Suite, Single/Single and Double/Single.
- Some room images appeared inconsistently.
- The room API response also changed between refreshes.
- The listings did not change while the page remained idle.

### Expected Result
Room listings should be consistent with the current backend availability and should not change unexpectedly between equivalent navigation states. Legitimate availability changes should be reflected accurately.

### Impact
Users may see inconsistent room choices and have difficulty deciding which room to book.

### Evidence
- Exploratory session EXP-002.
- Screenshots of room listings before and after navigation/refresh.
- Browser DevTools Network observations.

### Investigation Notes
The root cause has not been established. Possible areas to investigate include backend availability data, shared demo data, caching and frontend state handling.

This is a reproducible inconsistency observation, but further investigation is required to establish whether it is a confirmed defect or expected dynamic availability behavior.