-- Day 13: Chain of command
-- Write SQLite SQL (Turso). The result of your last statement is your answer.
with recursive hierarchy as
(
  -- Anchor member
  select
    manager_id as id,
    1 as level
  from elves
  where name = 'Holly Frostwhistle'
  union all
  -- Recursive member
  select
    manager_id as id,
    level + 1 as level
  from hierarchy as h
    join elves as e 
      on h.id = e.id
  -- Termination check
  where manager_id is not null 
)
select
  name,
  level
from hierarchy as h
  join elves as e
    on h.id = e.id
order by level asc
;
