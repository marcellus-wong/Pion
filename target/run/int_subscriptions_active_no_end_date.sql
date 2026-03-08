
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  -- ensures any active susbcription does not have an end date

SELECT

customer_id
, subscription_id
, subscription_end_date

from 
analytics.dbt_mwong.int_subscriptions
WHERE subscription_status = 'active'
AND subscription_end_date IS NOT NULL
  
  
      
    ) dbt_internal_test