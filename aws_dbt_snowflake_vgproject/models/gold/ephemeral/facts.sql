{% set configs = [
    {
        "table": ref('obt'),
        "columns": "GOLD_OBT.BOOKING_ID,GOLD_OBT.listing_id,GOLD_OBT.host_id,GOLD_OBT.total_amount,GOLD_OBT.ACCOMMODATES,GOLD_OBT.PRICE_PER_NIGHT_TAG,GOLD_OBT.BEDROOMS,GOLD_OBT.BATHROOMS",
        "alias": "GOLD_OBT"
    },
    {
        "table": ref('dim_listings'),
        "columns": "dim_listings.HOST_ID, dim_listings.PROPERTY_TYPE, dim_listings.ROOM_TYPE, dim_listings.PRICE_PER_NIGHT_TAG, dim_listings.ACCOMMODATES, dim_listings.BEDROOMS, dim_listings.BATHROOMS",
        "alias": "dim_listings",
        "join_condition": "GOLD_OBT.listing_id = dim_listings.listing_id"
    },
    {
        "table": ref('dim_hosts'),
        "columns": "dim_hosts.host_id as hosts_host_id, dim_hosts.host_since, dim_hosts.created_at as hosts_created_at_timestamp, dim_hosts.response_rate as Hosts_Created_AT",
        "alias": "dim_hosts",
        "join_condition": "dim_listings.host_id = dim_hosts.host_id"
    }
] %}

SELECT
    {% for config in configs %}
    {{ config.columns }} {% if not loop.last %},{% endif %}   
    {% endfor %}
FROM  
    {% for config in configs %}
    {% if loop.first %}
    {{ config.table }} as {{ config.alias }}
    {% else %}
    LEFT JOIN {{ config.table }} as {{ config.alias }} ON {{ config.join_condition }}
    {% endif %}
    {% endfor %}
