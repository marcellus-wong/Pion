
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select monthly_plan_cost
from analytics.dbt_mwong.int_plans
where monthly_plan_cost is null



  
  
      
    ) dbt_internal_test