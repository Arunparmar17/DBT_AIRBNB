with list
as (
select * from {{ref('dim_listings_cleansed')}}
)
,
host 
as( select * from  {{ref('dim_hosts_cleansed')}}
   )

select 
  list.listing_id,
  list.listing_name,
  list.room_type,
  list.minimum_nights,
  list.host_id,
  list.price,
  host.host_name,
  host.IS_SUPERHOST as host_IS_SUPERHOST,
  list.created_at,
  greatest(list.updated_at,host.updated_at) as updated_at
  from list join host 
  on (list.host_id=host.host_id)