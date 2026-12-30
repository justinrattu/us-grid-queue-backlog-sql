create schema if not exists raw;
create schema if not exists staging;
create schema if not exists analytics;

comment on schema raw is 'Data exactly as published by Berkeley Lab. Never edited';
comment on schema staging is 'Cleaned Data: real dates, consistent naming, not duplicates.';
comment on schema analytics is 'Tables and views that answer project questions';
