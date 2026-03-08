
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  -- 

select 

customer_id
, month_start
, mrr 

from analytics.dbt_mwong.fct_mrr_monthly
where mrr < 0
  
  
      
    ) dbt_internal_test