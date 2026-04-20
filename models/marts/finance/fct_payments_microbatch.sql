{{
    config(
        materialized='incremental',
        incremental_strategy='microbatch',
        event_time='created_at',
        begin='2018-01-01',
        batch_size='day'
    )
}}

select * from {{ ref('stg_stripe__payments') }}
