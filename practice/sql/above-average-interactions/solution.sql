WITH user_cte AS (
  SELECT user_id,
  count(session_id) as total_sessions
  from user_sessions
  group by user_id
  )

select user_id, total_sessions 
from user_cte
where total_sessions > (select avg(total_sessions) from user_cte)
order by total_sessions desc,
          user_id asc
