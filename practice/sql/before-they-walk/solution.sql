with loyal_cust as (
select u.user_id, username, sum(total_amount) as lifetime_spend 
from users u join transactions t 
on u.user_id = t.user_id
group by u.user_id
)
select user_id, username, lifetime_spend
from loyal_cust
order by lifetime_spend desc
limit 10
