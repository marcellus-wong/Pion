
select 

customer_id
, ltv

from {{ref('dim_customers')}}
where ltv < 0