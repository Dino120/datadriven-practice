SELECT
  pipe_name,
  MIN(start_at) AS first_run,
  MAX(start_at) as last_run,
  (COUNT(DISTINCT (year(start_at) *100 + MONTH(start_at)))) as active_months
FROM data_pipes
GROUP BY pipe_name
