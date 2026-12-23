SELECT
  user_id,
  COUNT(*) AS total_views
FROM page_views
WHERE viewed_at >= '2025-01-01 00:00:00'
  AND viewed_at < '2025-12-29 00:00:00'
GROUP BY user_id
