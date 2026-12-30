# US Power Grid Backlog: SQL Analysis

Where US energy projects stall while waiting to connect to the grid, and which ones drop out.

**Tools:** PostgreSQL, DBeaver, pgAdmin 4, Excel, Git

## Key findings so far

- 63.4% of the 38,201 projects have withdrawn, and 12.5% are operating.
- About a third of outcome dates are missing, so wait times cover only part of the data.
- 58% of operational projects have no recorded agreement date.

![Status and missing date charts](docs/images/grid_project_eda_30122026.png)

Read the full [data notes](docs/data_notes.md).

## Progress

Analysing grid project queue from each status, setting up database for further analysis.

## Data source

[Queued Up 2026 Edition](https://emp.lbl.gov/queues), Lawrence Berkeley National Laboratory and GridTracker, CC BY 4.0. The data file is not included here because of its size.
