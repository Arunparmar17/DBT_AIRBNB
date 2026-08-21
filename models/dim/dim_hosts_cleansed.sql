{{
config(
    materialized='table'
)
}}

WITH RAW_HOSTS
AS
(SELECT * FROM {{ref('src_hosts')}})

SELECT 
    host_id,
    NVL(host_name,'Anonymous') AS host_name,
    IS_SUPERHOST,
    CREATED_AT , 
    UPDATED_AT
FROM RAW_HOSTS
