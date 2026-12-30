CREATE SCHEMA IF NOT EXISTS raw;
CREATE SCHEMA IF NOT EXISTS staging;
CREATE SCHEMA IF NOT EXISTS analytics;

CREATE TABLE IF NOT EXISTS raw.queue_requests (
    q_id TEXT, q_status TEXT,
    q_date TEXT, prop_date TEXT, on_date TEXT, wd_date TEXT, ia_date TEXT,
    ia_phase_raw TEXT, ia_phase_clean TEXT,
    county TEXT, state TEXT, fips_code TEXT, poi_name TEXT, region TEXT,
    project_name TEXT, utility TEXT, entity TEXT, developer TEXT,
    cluster TEXT, service TEXT, project_type TEXT,
    type_1 TEXT, type_2 TEXT, type_3 TEXT, type_clean TEXT,
    mw_1 TEXT, mw_2 TEXT, mw_3 TEXT,
    q_year TEXT, prop_year TEXT
);

-- 1. Database check

SELECT current_database(), COUNT(*) FROM raw.queue_requests;

SELECT COUNT(*) AS row_count
FROM raw.queue_requests;

--2. How projects split by each status
SELECT q_status,
COUNT (*) AS projects, ROUND (100.0 * COUNT (*) / SUM(COUNT(*))
OVER (), 1)
AS pct_of_all
FROM raw.queue_requests GROUP BY q_status ORDER BY projects DESC;