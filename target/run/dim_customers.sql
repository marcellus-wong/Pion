
  
    



create or replace transient  table analytics.dbt_mwong.dim_customers
    
    
    
    as (
-- customer level subscription summary
-- includes tenure, churn, first/end dates

with plan_subscription as (
    
select

s.customer_id
, count(distinct subscription_id) total_subscription_count
, min(subscription_start_date) first_subscription_date
, max(subscription_start_date) latest_subscription_start_date
, max(case when subscription_status = 'cancelled' then subscription_end_date end) last_churn_date

-- monthly value of their current active susbcription
, sum(case when subscription_status = 'active' then p.monthly_plan_cost else 0 end) as current_active_mrr

from analytics.dbt_mwong.int_subscriptions s
inner join analytics.dbt_mwong.int_plans p on s.plan_id = p.plan_id
group by 1
)


-- takes monthly MRR and sums to get LTV
-- ensures alignment

, customer_LTV as (

select

customer_id
, sum(mrr) LTV

from analytics.dbt_mwong.fct_mrr_monthly
group by 1

)


-- ranking plans per customer to find higher tier and first tier 
, ranked_plans as (

select

s.customer_id
, p.plan_name
, row_number() over (partition by s.customer_id order by p.monthly_plan_cost desc, p.plan_name desc) rn_highest_tier
, row_number() over (partition by s.customer_id order by s.subscription_id, subscription_start_date) rn_first_plan -- order by sub id incase two subscriptions have the same start date

from analytics.dbt_mwong.int_subscriptions s
inner join analytics.dbt_mwong.int_plans p on s.plan_id = p.plan_id

)


-- getting names of the highest and first tier plans

, plan_names as (
select

customer_id
, max(case when rn_highest_tier = 1 then plan_name end) highest_tier_plan
, max(case when rn_first_plan = 1 then plan_name end) first_tier_plan

from ranked_plans
group by 1
)


-- getting most recent subscription record per customer
, ranked_subscriptions as (

select
customer_id
, subscription_status
, subscription_start_date
, subscription_id
, row_number() over (partition by customer_id order by subscription_id desc, subscription_start_date desc) rn_current_status -- order by sub id incase two subscriptions have the same start date

from analytics.dbt_mwong.int_subscriptions

)

, current_subscription_status as (

select
    
customer_id
, subscription_status current_subscription_status

from ranked_subscriptions
where rn_current_status = 1
)

select

-- customer fieldss
c.customer_id
, c.customer_first_name
, c.customer_surname
, c.customer_email
, c.customer_signup_timestamp
, c.customer_signup_date
, c.customer_region
, c.customer_marketing_source

-- customer tenure
, datediff(day, c.customer_signup_date, current_date()) customer_tenure_days
, datediff(month, c.customer_signup_date, current_date()) customer_tenure_months

-- subscription summary fields
, ps.first_subscription_date
, ps.latest_subscription_start_date
, ps.last_churn_date
, datediff(day, ps.last_churn_date, current_date()) days_since_last_churn_event
, date_trunc('month', ps.last_churn_date) as last_churn_month
, ps.total_subscription_count 
, css.current_subscription_status
, pn.highest_tier_plan
, pn.first_tier_plan

-- flags 
, case when css.current_subscription_status = 'active' then true else false end as is_active
, case when css.current_subscription_status = 'pending' then true else false end as is_pending
, case when css.current_subscription_status = 'cancelled' then true else false end as is_churned

-- LTV
, cASE WHEN l.ltv IS NULL THEN 0 ELSE l.ltv end as ltv
, ps.current_active_mrr

from analytics.dbt_mwong.int_customers c
left join plan_subscription ps on c.customer_id = ps.customer_id
left join plan_names pn on c.customer_id = pn.customer_id
left join current_subscription_status css on c.customer_id = css.customer_id
left join customer_LTV L on L.customer_id = c.customer_id
order by 1 asc

    )
;




  