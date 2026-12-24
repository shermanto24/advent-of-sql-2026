-- Day 4: Workshop hours
-- Write SQLite SQL (Turso). The result of your last statement is your answer.
select
  category,
  sum(build_minutes / 60.0) as hours
from wishes as w
  join toys as t
    on w.toy_id = t.id
group by category
order by
  hours desc,
  category
;
