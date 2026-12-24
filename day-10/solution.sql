-- Day 10: Reindeer games
-- Write SQLite SQL (Turso). The result of your last statement is your answer.
select
  name as reindeer,
  sum(km) as km
from flights as f
  join reindeer as r 
    on f.reindeer_id = r.id
where flown_on like '2026-11%'
group by reindeer
order by
  km desc,
  reindeer
;
