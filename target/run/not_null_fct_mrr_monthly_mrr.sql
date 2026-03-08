
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select mrr
from analytics.dbt_mwong.fct_mrr_monthly
where mrr is null



  
  
      
    ) dbt_internal_test