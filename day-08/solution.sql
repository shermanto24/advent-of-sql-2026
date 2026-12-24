-- Day 8: Whose badge?
-- Write SQLite SQL (Turso). The result of your last statement is your answer.
select
  name as elf,
  count(*) as entries
from nice_list_log as n
  join elves as e
    on n.recorded_by = e.id
where time(logged_at) < '05:00:00'
group by elf
order by
  entries desc,
  elf asc
;
