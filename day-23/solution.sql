-- Day 23: Setting it right
-- Write SQLite SQL (Turso). The result of your last statement is your answer.
with statuses as
(
  select 
    child_id,
    if(sum(points) >= 0, 'nice', 'naughty') as status
  from nice_list_log
  where not (time(logged_at) < '05:00' and terminal = 'LOGI-07')
  group by child_id
)
select
  status,
  count(child_id) as children
from statuses
group by status
;
