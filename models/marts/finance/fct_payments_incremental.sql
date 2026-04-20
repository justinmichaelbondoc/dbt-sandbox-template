{{
    config(
        materialized='incremental',
        incremental_strategy='append'
    )
}}

select * from {{ ref('stg_stripe__payments') }}

{%- if is_incremental() %}
    where created_at > (select max(created_at) from {{ this }})
{%- endif %}
