-- Day 19: A heavy sleigh
-- Write SQLite SQL (Turso). The result of your last statement is your answer.
with nice_children_rec as
(
  select child_id
  from nice_list_log
  group by child_id
  having sum(points) >= 0
),
weight_rec as
(
  select
    'recorded' as version,
    sum(weight_g) / 1000.0 as load_kg
  from wishes as w
    join nice_children_rec as n
      on w.child_id = n.child_id
    join toys as t
      on w.toy_id = t.id
),
nice_children_true as
(
  select child_id
  from nice_list_log
  where not (terminal = 'LOGI-07' and time(logged_at) < '05:00')
  group by child_id
  having sum(points) >= 0
),
weight_true as
(
  select
    'true' as version,
    sum(weight_g) / 1000.0 as load_kg
  from wishes as w
    join nice_children_true as n
      on w.child_id = n.child_id
    join toys as t
      on w.toy_id = t.id
)
select * from weight_rec
union all
select * from weight_true
;
