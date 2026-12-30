# **US Power Grid - EDA**

*Data: Lawrence Berkeley National Laboratory and GridTracker, Queued Up 2026 Edition, CC BY 4.0.

Analysis: Rafael Justin Rattu*

*Date: 30/12/2026*



### Data Notes:

* Analysis identified following status counts of 38201 projects:

|Status|Counts|Pct/Category|
|-|-|-|
|Active|8513|22.28%|
|**Operational**|4789|12.54%|
|Unknown|10|0.03%|
|Suspended|668|1.75%|
|**Withdrawn**|24221|63.40%|

* Berkeley has noted approximately 8,200 active projects which currently do not match the initial counts.
* 24,221 projects were withdrawn (63.4%) which identified the grid projects which did  finish or withdraw - not equal to a project's drop-out rate.



**Withdrawal \& Operational Date Comparison:**

* **Withdrawn Projects:** when considered with its withdrawal dates (wd\_date), a total of 8,639 projects (35.67%) of projects did not specify.
* **Operational Projects:** 1500 (31.32%) projects were operational but did not contain an operational date (on\_date)



**Key Findings:**

* 15,582 withdrawn projects had recorded withdrawal dates, similarly with 3,289 operational projects having on\_date.



**Are these wait times reliable?**

* Based on preliminary findings, project wait times do not fully represent the state of operational/withdrawn projects due to limited information on withdrawal or operational starting dates.
* Suggest identifying exact queue time from q\_date and identify which projects do have corresponding on\_date and wd\_date.



**Project Statuses and ia\_date (connection agreement)**

|Status|No ia\_date|Pct|
|-|-|-|
|Withdrawn|22863|94.39%|
|Active|7122|83.66%|
|Operational|2772|57.88%|



* ia\_dates may be considered as a midpoint in which the projects are in queue and have applied for a connection agreement.
* This identifies where projects get stuck (proceed to operate and active or withdrawn).


**How to Handle this Issue:**

* rely on projects which have queue dates and also have on\_date or wd\_date.
* Projects that are unknwon may not represent overall condition as it could be left out (0.03% of total projects).
* Leave out suspended projects (1.75% of total projects) considering small percentage of sample.
* ia\_date is used only to split the wait into approval and construction stages. Only 4,833 projects (13%) have one, so results cover a subset. It is not required for total wait time.





