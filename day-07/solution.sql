-- Day 7: The night shift
-- Write SQLite SQL (Turso). The result of your last statement is your answer.
select
  date(logged_at) as night,
  count(*) as entries
from nice_list_log
where time(logged_at) < '05:00:00'
group by night
order by night
;
