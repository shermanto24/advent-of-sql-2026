-- Day 20: Seven reindeer
-- Write SQLite SQL (Turso). The result of your last statement is your answer.
select sum(max_load_kg) as capacity_kg
from reindeer
where id in (select reindeer_id from flights where flown_on >= '2026-11-26')
;
