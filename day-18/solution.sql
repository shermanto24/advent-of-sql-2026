-- Day 18: Caught in the act
-- Write SQLite SQL (Turso). The result of your last statement is your answer.
with fake_entries as
(
  select
    id as entry_id,
    logged_at
  from nice_list_log
  where
    terminal = 'LOGI-07' and
    time(logged_at) < '05:00'
),
swipeins_per_fake_entry as
(
  select
    elf_id,
    door,
    direction,
    row_number() over (partition by entry_id, elf_id order by swiped_at desc) as rn
  from door_swipes as d
    join fake_entries as f
      on swiped_at <= logged_at
)
select
  name as elf,
  count(*) as entries
from swipeins_per_fake_entry as s
  join elves as e
    on s.elf_id = e.id
where 
  rn = 1
  and door = 'Logistics Bay'
  and direction = 'in'
;
