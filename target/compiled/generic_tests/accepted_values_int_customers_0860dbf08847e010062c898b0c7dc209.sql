
    
    

with all_values as (

    select
        customer_marketing_source as value_field,
        count(*) as n_records

    from analytics.dbt_mwong.int_customers
    group by customer_marketing_source

)

select *
from all_values
where value_field not in (
    'referral','paid_social','google_ads','organic'
)


