
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        plan_name as value_field,
        count(*) as n_records

    from analytics.dbt_mwong.fct_mrr_monthly
    group by plan_name

)

select *
from all_values
where value_field not in (
    'Basic','Pro','Enterprise'
)



  
  
      
    ) dbt_internal_test