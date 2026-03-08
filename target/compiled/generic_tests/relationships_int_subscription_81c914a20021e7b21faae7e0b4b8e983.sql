
    
    

with child as (
    select plan_id as from_field
    from analytics.dbt_mwong.int_subscriptions
    where plan_id is not null
),

parent as (
    select plan_id as to_field
    from analytics.dbt_mwong.int_plans
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null


