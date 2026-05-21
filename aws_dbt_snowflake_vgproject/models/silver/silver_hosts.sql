{{config(materialized='incremental', unique_key='HOST_ID')}}

SELECT 
    host_id, 
    Replace(host_name, '', '_') AS host_name,
    host_since as host_since,
    is_superhost as is_superhost,   
    response_rate as response_rate,    
    case
    when response_rate >95 then 'Excellent'
    when response_rate > 80 then 'High'
    when response_rate > 60 then 'Medium'
    else 'Low'
    end as response_rate_quality,

    created_at as created_at

    from {{ ref('bronze_hosts')}}
    
    
    