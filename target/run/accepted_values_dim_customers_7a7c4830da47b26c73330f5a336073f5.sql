
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        current_subscription_status as value_field,
        count(*) as n_records

    from analytics.dbt_mwong.dim_customers
    group by current_subscription_status

)

select *
from all_values
where value_field not in (
    'active','cancelled','pending'
)



  
  
      
    ) dbt_internal_test