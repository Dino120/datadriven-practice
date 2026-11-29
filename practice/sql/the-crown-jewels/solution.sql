WITH TOP_JEWELS AS (select product_name, sum(total_amount) as total_revenue
from products p join transactions t on
p.product_id = t.product_id
group by p.product_id
)
SELECT product_name, total_revenue FROM TOP_JEWELS
order by total_revenue desc
limit 5
