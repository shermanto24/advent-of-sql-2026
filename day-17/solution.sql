-- Day 17: Every single time
-- Write SQLite SQL (Turso). The result of your last statement is your answer.
with edit_nights as
(
  select distinct date(logged_at) as night
  from nice_list_log
  where
    time(logged_at) < '05:00' and
    terminal = 'LOGI-07'
),
logistics_bay_swipeins as
(
  select distinct
    elf_id,
    date(swiped_at) as night
  from door_swipes
  where 
    time(swiped_at) < '05:00' and
    door = 'Logistics Bay' and
    direction = 'in' and
    night in (select night from edit_nights)
  order by elf_id
)
select name as elf
from logistics_bay_swipeins as l
  join elves as e
    on l.elf_id = e.id
group by elf
having count(night) = (select count(night) from edit_nights)
;
