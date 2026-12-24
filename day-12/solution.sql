-- Day 12: Quality control
-- Write SQLite SQL (Turso). The result of your last statement is your answer.
select
  name as elf,
  count(*) as builds,
  sum(not passed_qc) as failed
from builds as b
  join elves as e
    on b.elf_id = e.id
group by elf
having builds >= 20
order by
  1.0 * failed / builds desc,
  elf
limit 3
;
