select fct.listing_id
from {{ref('fct_reviews')}}  fct
inner join {{ref('dim_listings_cleansed')}} l
on fct.listing_id= l.listing_id
where  cast (fct.review_date as date)   < cast ( l.created_at as date)
limit 10