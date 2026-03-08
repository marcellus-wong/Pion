
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  -- This test ensures that there is only one row per customer per month for fct_mrr_monthly

select 

customer_id
, month_start
, count(*) row_count

from analytics.dbt_mwong.fct_mrr_monthly
group by 1,2
having count(*) > 1
  
  
      
    ) dbt_internal_test