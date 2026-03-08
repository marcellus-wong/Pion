
select 

customer_id
, ltv

from analytics.dbt_mwong.dim_customers
where ltv < 0