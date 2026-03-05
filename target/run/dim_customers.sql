
  
    



create or replace transient  table analytics.dbt_mwong.dim_customers
    
    
    
    as (with plan_subscription as (
    
SELECT
s.*
, p.plan_name
, p.monthly_plan_cost

from
analytics.dbt_mwong.int_subscriptions s
inner join analytics.dbt_mwong.int_plans p on s.plan_id = p.plan_id

)





select 
c.customer_id
, customer_first_name
, customer_surname
, customer_email
, customer_signup_timestamp
from 
analytics.dbt_mwong.int_customers c 
left join plan_subscription p on c.customer_id = p.customer_id


-- split customer_name out in first and surname?
-- emaiil is fine
-- sum monthly cost? need to calc how long they've been a member for
    )
;




  