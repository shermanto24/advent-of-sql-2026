-- Day 2: Letters from everywhere
-- Write SQLite SQL (Turso). The result of your last statement is your answer.
select 
  count(id) as children,
  country
from children
group by country
order by 
  children desc,
  country asc
;
