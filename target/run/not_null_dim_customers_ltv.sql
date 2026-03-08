
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select ltv
from analytics.dbt_mwong.dim_customers
where ltv is null



  
  
      
    ) dbt_internal_test