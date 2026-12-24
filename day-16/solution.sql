-- Day 16: Who was there?
-- Write SQLite SQL (Turso). The result of your last statement is your answer.
select
  name as elf,
  count(distinct date(swiped_at)) as nights
from door_swipes as d
  join elves as e
    on d.elf_id = e.id
where 
  door = 'Logistics Bay' and
  direction = 'in' and
  time(swiped_at) < '05:00'
group by elf_id
order by nights desc
;
