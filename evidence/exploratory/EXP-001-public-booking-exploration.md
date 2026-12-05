## Additional Finding: Room Listings Change Across Refreshes

### Observation
During repeated page refreshes, the room listings did not remain consistent.

The observed differences included:
- Different numbers of rooms displayed.
- Different room types appearing across refreshes.
- Some rooms appearing in one refresh and disappearing in another.
- Room images appearing inconsistently.

Four screenshots were captured to demonstrate the different room listings.

### Expected Result
Room listings and their associated room information should be consistent with the application's current room and availability data. Any changes in availability should be explainable by booking activity or updated inventory.

### Actual Result
The displayed room listings changed across repeated refreshes. The differences were visible even when no deliberate booking action was performed between those observations.

### Risk
Users may receive inconsistent information when comparing accommodation options or deciding which room to book.

### Evidence
- `EXP-001-room-refresh-01.png`
- `EXP-001-room-refresh-02.png`
- `EXP-001-room-refresh-03.png`
- `EXP-001-room-refresh-04.png`

### Investigation Notes
The root cause has not been established. The room API response also changed during the observations. Further investigation is needed to determine whether this behaviour is caused by changing backend data, shared demo data, availability logic or frontend rendering.