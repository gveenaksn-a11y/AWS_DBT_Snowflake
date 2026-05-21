{{ config(materialized = 'incremental', unique_key='booking_id') }}

    select
        booking_id,
        listing_id,
        booking_date,
        {{ multiply('nights_booked','booking_amount',2)}} + CLEANING_FEE + SERVICE_FEE as TOTAL_AMOUNT,
        BOOKING_STATUS,
        CREATED_AT

        FROM 
        {{ref('bronze_bookings')}}  
        



        
    
   

