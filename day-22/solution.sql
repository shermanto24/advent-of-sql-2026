-- Day 22: Two trips
-- Write SQLite SQL (Turso). The result of your last statement is your answer.
with nice_list as
(
  select child_id
  from nice_list_log
  where not (terminal = 'LOGI-07' and time(logged_at) < '05:00')
  group by child_id
  having sum(points) >= 0
),
delivery_order as
(
  select
    utc_offset,
    sum(weight_g) / 1000.0 as load_kg
  from children as c
    join nice_list as n
      on c.id = n.child_id
    join wishes as w
      on c.id = w.child_id
    join toys as t
      on w.toy_id = t.id
  group by utc_offset
),
reindeer_capacity as
(
  select sum(max_load_kg) as capacity_kg
  from
  (
    select reindeer_id
    from flights
    where flown_on >= '2026-11-26'
    group by reindeer_id
  ) as f
    join reindeer as r
      on f.reindeer_id = r.id
)
select
  utc_offset,
  sum(load_kg) over (order by utc_offset desc) as cumulative_kg,
  if(sum(load_kg) over (order by utc_offset desc) > (select capacity_kg from reindeer_capacity), 2, 1) as trip
from delivery_order
;
