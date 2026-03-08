
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  -- cancelled subscriptions have an end date

SELECT

customer_id
, subscription_id
, subscription_end_date

from 
analytics.dbt_mwong.int_subscriptions
WHERE subscription_status = 'cancelled'
AND subscription_end_date IS NULL -- cancelled subscriptions should have end date
  
  
      
    ) dbt_internal_test