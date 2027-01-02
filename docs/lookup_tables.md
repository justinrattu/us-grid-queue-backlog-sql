\# Lookup Tables and Joins



Date: 02/01/2027 - Justin Rattu



\## What was built



\- `staging.entities`: 57 grid operators and utilities, each with its region.

\- `staging.technologies`: 49 technologies, sorted into 5 energy groups.

\- Foreign keys link every project to both tables.



\## Check



Joining all three tables returns 38,066 rows, so no projects were lost or duplicated.



\## Withdrawal rate by energy group



| Energy group | Projects | Withdrawn, all projects | Withdrawn, applied before 2022 |

|---|---|---|---|

| Renewable | 20,789 | 68.8% | 74.0% |

| Storage | 5,930 | 59.3% | 70.0% |

| Mixed | 5,053 | 55.4% | 62.3% |

| Fossil | 4,350 | 56.7% | 63.6% |

| Other | 1,944 | 58.1% | 66.8% |



Newer projects have had less time to withdraw, so the last column is a fairer comparison.



\## What this shows



\- Renewable projects have the highest withdrawal rate (68.8%) and make up about 55% of all projects.

\- Among projects that applied before 2022, the gap with storage falls from 9.5 to 4.0 points. Much of it exists because storage projects are newer.

\- The gap with fossil projects stays above 10 points, so timing alone does not explain it.

\- This does not prove that being renewable causes withdrawal. Region and project size could also matter.

