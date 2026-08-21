{{
config(
    materialized='table'
)
}}

with fct_reviews as (
    select * from {{ref('fct_reviews')}}
),

fullmoon_reviews as (
    select * from  {{ref('seed_full_moon_dates')}}
  )

  select r.*,
  case when fmr.full_moon_date is null then 'not full moon' else 'full moon' end as is_full_moon
  from fct_reviews r
  left join fullmoon_reviews fmr
    on to_date(r.review_date) = dateadd(day, 1, fmr.full_moon_date)
