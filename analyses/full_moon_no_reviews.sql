with mart_fullmoon_reviews as
(
    select *
    from {{ ref('mart_fullmoon_reviews') }} as fmr
)

select
    fmr.is_full_moon,
    fmr.review_sentiment,
    count(*) as review_count 
from mart_fullmoon_reviews as fmr
group by fmr.is_full_moon,
    fmr.review_sentiment
order by fmr.is_full_moon,
    fmr.review_sentiment