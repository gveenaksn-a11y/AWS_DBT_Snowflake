{{
    config(
        materialized = 'ephemeral'
    )
}}

with listings as
(
    select
    listing_id,
    property_type,
    city,
    country,
    bedrooms,
    bathrooms,
    accommodates,
    minimum_nights,
    review_scores_rating,
    review_scores_location,
    review_scores_value,
    price_per_night,
    created_at
    from 
    {{ref('obt')}}
    
)
select * from listings