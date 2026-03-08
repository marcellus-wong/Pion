
    
    

with all_values as (

    select
        subscription_status as value_field,
        count(*) as n_records

    from analytics.dbt_mwong.int_subscriptions
    group by subscription_status

)

select *
from all_values
where value_field not in (
    'pending','active','cancelled'
)


