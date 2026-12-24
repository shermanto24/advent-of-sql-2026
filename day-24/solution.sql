-- Day 24: Santa's message
-- Write SQLite SQL (Turso). The result of your last statement is your answer.
with fake_entries as
(
  select
    child_id,
    row_number() over (order by logged_at) as idx
  from nice_list_log
  where
    terminal = 'LOGI-07' and
    time(logged_at) < '05:00'
),
first_letters as
(
  select
    substr(name, 1, 1) as first_let
  from wishes as w
    join fake_entries as f
      on w.child_id = f.child_id
    join toys as t
      on w.toy_id = t.id
  where rank = 1
  order by idx
)
select group_concat(first_let, '') as message
from first_letters
;
