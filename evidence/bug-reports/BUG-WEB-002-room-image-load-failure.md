# BUG-WEB-002: Room Image Availability Changes Along With Room API Response

**Environment:** https://automationintesting.online/  
**Category:** UI / API Integration  
**Severity:** Medium (proposed)  
**Priority:** P2 (proposed)

### Preconditions
- Website is accessible.
- Browser DevTools Network tab is open.

### Steps to Reproduce
1. Open the website.
2. Navigate to the room listing.
3. Open DevTools → Network.
4. Observe room API responses and image requests.
5. Refresh the page several times.
6. Compare the room data, image references and corresponding image request statuses.

### Actual Observation
- Room listing data changed across refreshes.
- During one observation, a room image request returned HTTP 404.
- After refreshing, the room API response also changed and returned data associated with images that loaded successfully with HTTP 200.
- The image availability appeared to change along with the room API response.

### Expected Result
Room API responses and their associated image references should remain consistent and resolve to valid image resources for the displayed room data.

### Impact
Inconsistent room data and image availability may make it difficult for users to compare rooms reliably.

### Evidence
- DevTools Network screenshots showing the room API response and image request statuses.
- Exploratory session EXP-002.

### Investigation Notes
This is an observed correlation, not a confirmed root cause. Further investigation is required to determine whether changing backend data, image references or external resource availability is responsible.