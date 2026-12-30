# **US Power Grid - EDA**

*Data: Lawrence Berkeley National Laboratory and GridTracker, Queued Up 2026 Edition, CC BY 4.0.

Analysis: Justin Rattu*

*Date: 30/12/2026*





***Context:** New US power projects must apply for a grid connection and wait for approval before they can operate. This waiting list, the interconnection queue, has become a major backlog. This project explores where projects stall and which ones drop out.*



*Questions:*

*1. How long do projects wait?*

*2. Which projects withdraw, and when?*

*3. Which regions or project types are delayed the most?*



*Scope: 38,201 connection requests from 7 regional grid operators and 50 utilities, grouped into 9 US regions.*



*Timeline: Requests submitted from November 1995 to December 2025. Status is as of the end of 2025.*



*Methodology:*

*\* Reviewed the data codebook to identify the status and date columns.*

*\* Used Excel (filters, COUNTIFS) to count projects by status and find missing dates.*

*\* Built Excel charts to compare recorded and missing dates.*

*\* Set rules for handling missing dates and unclear statuses.*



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
* 24,221 projects (63.4%) have withdrawn so far. This is not a final drop-out rate, because active projects may still finish or withdraw.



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



* ia\_date marks when a project signed its connection agreement, a midpoint between applying (q\_date) and operating (on\_date).
* It helps show whether projects get stuck before approval or during construction.



**How to Handle this Issue:**

* rely on projects which have queue dates and also have on\_date or wd\_date.
* Leave out projects with unknown status (10 projects, 0.03% of total), as they are too few to affect the results.
* Leave out suspended projects (1.75% of total projects) considering small percentage of sample.
* ia\_date is used only to split the wait into approval and construction stages. Only 4,833 projects (13%) have one, so results cover a subset. It is not required for total wait time.





