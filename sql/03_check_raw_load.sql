--3. Data format check - dates
SELECT q_date, COUNT(*) AS projects
FROM raw.queue_requests WHERE q_date !~ '^\d{4}-\d{2}-\d{2}' GROUP BY q_date ORDER BY
projects DESC LIMIT 10;