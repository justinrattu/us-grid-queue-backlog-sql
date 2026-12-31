-- Data Quality Report

select * from raw.queue_requests;

--1. How many values are missing in the data

select count(*) - count(q_date) as missing_q_date,
count(*) - count(on_date) as missing_on_date,
count(*) - count(wd_date) as missing_wd_date,
count(*) - count(ia_date) as missing_ia_date,
count(*) - count(state) as missing_state
from raw.queue_requests;

--2. Duplicate Requests
select entity, q_id, count(*) as copies, project_type
from raw.queue_requests
group by entity, q_id, project_type
having count(*) > 1
order by entity, q_id;

--3. Date Errors
select count(*) filter (where on_date::date < q_date::date) as started_before_application,
count(*) filter (where wd_date::date < q_date::date) as withdrew_before_queue,
count(*) filter (where on_date::date < ia_date::date) as started_before_connected
from raw.queue_requests;

--Duplicate checks
select * from raw.queue_requests
where entity = 'NYISO' and q_id = '107';

select entity,q_id, string_agg(mw_1, '/') as sizes,
string_agg(type_clean, '/') as types
from raw.queue_requests
group by entity, q_id
having count(*) > 1
and (count(distinct mw_1) > 1 or count(distinct type_clean) > 1);