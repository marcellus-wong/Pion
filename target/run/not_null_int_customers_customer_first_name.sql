
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select customer_first_name
from analytics.dbt_mwong.int_customers
where customer_first_name is null



  
  
      
    ) dbt_internal_test