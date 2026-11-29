select call_id, rtrim(endpoint) as endpoint from api_calls
-- where length(endpoint) = length(rtrim(endpoint))
