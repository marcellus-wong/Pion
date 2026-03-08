
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  -- This test will ensure that LTV from dim_customers and total MRR from fct_mrr_monthly are aligned

with total_mrr as (
    
select 

customer_id
, sum(MRR) total_MRR

from analytics.dbt_mwong.fct_mrr_monthly
group by 1
)


select 

c.customer_id
, c.LTV 
, tm.total_MRR
, (tm.total_MRR - c.LTV) discrepnacy

from analytics.dbt_mwong.dim_customers c
left join total_mrr tm on c.customer_id = tm.customer_id
where abs(tm.total_MRR - c.LTV) > 0

  
  
      
    ) dbt_internal_test