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

Analysis identified that 50 projects started before it queued, meanwhile 6projects withdrew before the queue and 223 projects have a start date earlier than their agreement date.



d.  Duplicate entity checks

135 requests appear twice (same entity and q\_id).

All pairs share the same application date, status and region, and 132 also

match on energy type and size. I treated them as duplicate records, not

separate projects. Three pairs with conflicting details were flagged for review.





01/01/2027

Cleaning rules (Day 4)



\- Kept the fuller row from each of the 135 duplicate pairs, leaving 38,066 projects.

\- Kept every status, and used `can\_measure\_wait` to mark projects with usable dates.

\- Wait times can be measured for 15,367 withdrawn and 3,098 operational projects.

\- Left projects out of wait times if they ended before they applied.

