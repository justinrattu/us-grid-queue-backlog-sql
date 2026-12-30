CREATE SCHEMA IF NOT EXISTS raw;
CREATE SCHEMA IF NOT EXISTS staging;
CREATE SCHEMA IF NOT EXISTS analytics;

COMMENT ON SCHEMA raw IS 'Data exactly as published by Berkeley Lab. Never edited';
COMMENT ON SCHEMA staging IS 'Cleaned Data: real dates, consistent naming, not duplicates.';
COMMENT ON SCHEMA analytics IS 'Tables and views that answer project questions';
