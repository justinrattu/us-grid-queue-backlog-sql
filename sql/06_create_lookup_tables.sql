drop table if exists staging.entities cascade;
drop table if exists staging.technologies cascade;

-- One row per grid operator or utility
create table staging.entities as
select distinct entity, region
from staging.queue_requests;

alter table staging.entities add primary key (entity);

-- one row per technology, with a broader group

create table staging.technologies as 
select distinct technology,
case when technology like '%+%' then 'Mixed'
when technology in ('Solar', 'Wind', 'Offshore Wind', 'Hydro', 'Geothermal') then 'Renewable'
when technology in ('Gas', 'Coal', 'Oil', 'Diesel')
then 'Fossil'
when technology in ('Battery', 'Other Storage') then 'Storage'
else 'Other' end as energy_group from staging.queue_requests;

alter table staging.technologies add
primary key (technology);

--Link projects to both tables

alter table staging.queue_requests add foreign key (entity)
references staging.entities (entity),
add foreign key (technology) references 
staging.technologies (technology);


-- Did the join keep every project?
select count(*) as joined_rows
from staging.queue_requests q
join staging.entities e on e.entity = q.entity
join staging.technologies t on t.technology  = q.technology;

--Which energy groups withdraw most
select t.energy_group,
count(*) as projects,
round(100.0 * count(*) filter (where q.status = 'withdrawn') / count(*), 1)
as pct_withdrawn
from staging.queue_requests q
join staging.technologies t on t.technology = q.technology
group by t.energy_group
order by projects desc;

-- is it a fair comp?
select t.energy_group,
round(100.0 * count(*) filter (where q.request_date >= '2022-01-01')/count(*),
1) as pct_recent,
round(100.0 * count(*) filter (where q.status = 'withdrawn' and q.request_date < '2022-01-01')
/count(*) filter (where q.request_date < '2022-01-01'), 1) as pct_withdrawn_older
from staging.queue_requests q
join staging.technologies t on t.technology = q.technology
group by t.energy_group
order by count(*) desc;