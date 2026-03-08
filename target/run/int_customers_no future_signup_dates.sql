
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  -- customer cannot sign up in the future

SELECT

customer_id
, customer_signup_date

from 
analytics.dbt_mwong.int_customers
WHERE customer_signup_date > CURRENT_DATE() -- can be >= depending on the refresh schedule of data
  
  
      
    ) dbt_internal_test