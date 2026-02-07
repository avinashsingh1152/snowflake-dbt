select 
    id as payment_id,
    orderid as order_id,
    amount * 92 as amount, 
    status,
    paymentmethod as payment_method,
    CREATED
from {{ source('stripe', 'payments')}}