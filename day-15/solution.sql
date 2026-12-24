-- Day 15: Cookie fuel
-- Write SQLite SQL (Turso). The result of your last statement is your answer.
with daily as
(
  select
    date(baked_at) as day,
    sum(cookies) as cookies
  from cookie_batches
  group by day
),
averaged as
(
  select 
    *,
    avg(cookies) over (order by day asc rows between 2 preceding and current row) as avg_3d
  from daily
)
select *
from averaged
where day between '2026-11-24' and '2026-11-31'
order by day asc
;
