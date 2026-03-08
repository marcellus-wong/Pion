
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        highest_tier_plan as value_field,
        count(*) as n_records

    from analytics.dbt_mwong.dim_customers
    group by highest_tier_plan

)

select *
from all_values
where value_field not in (
    'Basic','Pro','Enterprise'
)



  
  
      
    ) dbt_internal_test