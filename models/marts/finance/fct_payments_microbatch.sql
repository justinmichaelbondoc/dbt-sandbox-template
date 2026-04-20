{{
    config(
        materialized='incremental',
        incremental_strategy='microbatch',
        event_time='created_at',
        begin='2024-01-01',
        batch_size='month'
    )
}}

select * from {{ ref('stg_stripe__payments') }}
