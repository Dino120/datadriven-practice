SELECT user_id, count(*) as total_views FROM page_views 
where viewed_at >='2025-01-01 00:00:00'
and viewed_at < '2025-12-29 00:00:00'
group by user_id
order by user_id
limit 4
