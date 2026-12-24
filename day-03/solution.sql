-- Day 3: Most wanted
-- Write SQLite SQL (Turso). The result of your last statement is your answer.
select 
  name as toy,
  count(child_id) as wishes
from wishes as w
  join toys as t 
    on w.toy_id = t.id
group by toy
order by 
  wishes desc,
  toy asc
limit 3
;
