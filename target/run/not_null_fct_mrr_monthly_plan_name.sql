
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select plan_name
from analytics.dbt_mwong.fct_mrr_monthly
where plan_name is null



  
  
      
    ) dbt_internal_test