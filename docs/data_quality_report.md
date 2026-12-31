# Data Quality Report

Date: 31/12/2026 - Justin Rattu



Data quality identification through SQL.



a. How many values are missing in the data:	

1. 665 projects have missing queue dates.
2. 34,492 have missing on\_date
3. 22,578 have missing withdrawal dates.
4. 33,368 projects have missing ia\_dates.
5. 1,235 projects did not identify states.



b. Duplicate grid project requests

135 projects had duplicated records in the queue, mostly generation projects.



c. Date errors

Analysis identified that 50 projects started before it queued, meanwhile 6projects withdrew before the queue and 223 projects operated without a grid connection agreement.



d.  Duplicate entity checks

135 requests appear twice (same entity and q\_id).

All pairs share the same application date, status and region, and 132 also

match on energy type and size. I treated them as duplicate records, not

separate projects. Three pairs with conflicting details were flagged for review.

