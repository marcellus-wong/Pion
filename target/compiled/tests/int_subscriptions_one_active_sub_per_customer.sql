-- at most one active subscription for each customer

select

customer_id
, count(*) active_subscription_count

from analytics.dbt_mwong.int_subscriptions
where subscription_status = 'active'
group by customer_id
having count(*) > 1