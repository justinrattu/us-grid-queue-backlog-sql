--1. Building the table
drop table if exists staging.queue_requests;

create table staging.queue_requests as
with ranked as (select *,
row_number () over (partition by entity,q_id order by
(on_date is not null) desc, (county is not null) desc)
as copy_number
from raw.queue_requests),
typed as 
(select entity, q_id, region, state, county, developer, 
q_status as status,
type_clean as technology,
coalesce(project_type, 'Unknown') as project_type,
replace (mw_1, ',', '.')::numeric as main_mw,
q_date::date as request_date,
ia_date::date as agreement_date,
case when q_status = 'operational' then on_date::date end as operation_date,
case when q_status = 'withdrawn' then wd_date::date end as withdrawal_date
from ranked
where copy_number = 1)

select *,
coalesce(operation_date, withdrawal_date) - request_date as wait_days,
coalesce(coalesce(operation_date, withdrawal_date) >= request_date,
false) as can_measure_wait
from typed;

alter table staging.queue_requests add primary key (entity, q_id);

--Staging checks

--1. were only the duplicates removed?

select (select count(*) from raw.queue_requests) as raw_rows,
(select count(*) from staging.queue_requests) as staging_rows;

--2. How many projects have a useable wait time
select status,
count(*) as projects,
count(*) filter (where can_measure_wait) as measureable
from staging.queue_requests group by status
order by projects desc;