-- Day 6: Changed overnight
-- Write SQLite SQL (Turso). The result of your last statement is your answer.
with scores as
(
  select
    child_id,
    sum(if(logged_at <= '2026-11-16', points, 0)) as score_before,
    sum(points) as score_now
  from nice_list_log
  group by child_id
)
select count(child_id) as children
from scores
where
  score_before >= 0 and 
  score_now < 0
;
