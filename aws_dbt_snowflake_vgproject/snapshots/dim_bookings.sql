{% snapshot dim_bookings %}

{{
    config(
      target_schema='snapshots',
      unique_key='booking_id',
      strategy='timestamp',
      updated_at='created_at'
    )
}}

select * from {{ ref('bookings') }}

{% endsnapshot %}
