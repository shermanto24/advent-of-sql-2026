-- Day 5: Checking it twice
-- Write SQLite SQL (Turso). The result of your last statement is your answer.
with scores as
(
  select 
    child_id,
    sum(points) as score
  from nice_list_log
  group by child_id
)
select
  if(score >= 0, 'nice', 'naughty') as status,
  count(child_id) as children
from scores
group by status
order by status
;
