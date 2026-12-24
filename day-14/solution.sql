-- Day 14: Which terminal?
-- Write SQLite SQL (Turso). The result of your last statement is your answer.
select
  terminal,
  location,
  count(*) as entries
from terminals as t
  join nice_list_log as n
    on t.id = n.terminal
where time(logged_at) < '05:00'
group by 1, 2
order by
  entries desc,
  terminal
;
