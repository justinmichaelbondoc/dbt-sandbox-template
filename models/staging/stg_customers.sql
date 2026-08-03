select
    customer_id,
    first_name,
    last_name,
    email,
    status
from {{ ref('raw_customers') }}
