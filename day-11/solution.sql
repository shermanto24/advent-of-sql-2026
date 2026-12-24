-- Day 11: Grounded
-- Write SQLite SQL (Turso). The result of your last statement is your answer.
select
  name as reindeer,
  max(flown_on) as last_flight
from flights as f
  join reindeer as r
    on f.reindeer_id = r.id
group by reindeer
having max(flown_on) < '2026-11-26'
order by reindeer
;
