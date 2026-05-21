{{
    config(
        materialized = 'ephemeral'
    )
}}

with hosts as
(
    select
    host_id,
    host_name,
    host_since,
    created_at
    from 
    {{ref('obt')}}
    
)
select * from hosts ;