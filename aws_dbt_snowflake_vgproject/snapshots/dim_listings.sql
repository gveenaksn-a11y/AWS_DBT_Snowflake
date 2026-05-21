{% snapshot dim_listings %}

{{
    config(
      target_schema='snapshots',
      unique_key='listing_id',
      strategy='timestamp',
      updated_at='created_at'
    )
}}

select * from {{ ref('silver_listings') }}

{% endsnapshot %}
