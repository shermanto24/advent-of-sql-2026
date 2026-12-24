-- Day 9: Wish you were here
-- Write SQLite SQL (Turso). The result of your last statement is your answer.
select
  name as elf,
  count(*) as entries
from nice_list_log as n
  join elves as e1
    on n.recorded_by = e1.id
  join elf_leave as e2
    on n.recorded_by = e2.elf_id
    and date(logged_at) between from_date and to_date
group by elf
order by
    entries desc,
    elf
;
