-- Day 21: Racing the sun
-- Write SQLite SQL (Turso). The result of your last statement is your answer.
with nice_children_true as
(
  select child_id
  from nice_list_log
  where not (terminal = 'LOGI-07' and time(logged_at) < '05:00')
  group by child_id
  having sum(points) >= 0
)
select
  utc_offset,
  count(distinct n.child_id) as children,
  sum(weight_g) / 1000.0 as load_kg
from nice_children_true as n
  join children as c
    on n.child_id = c.id
  join wishes as w
    on c.id = w.child_id
  join toys as t
    on w.toy_id = t.id
group by utc_offset
order by utc_offset desc
;
