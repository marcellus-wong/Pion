
  
    



create or replace transient  table analytics.dbt_mwong.fct_mrr_monthly
    
    
    
    as (-- Grain: one row per customer per month
-- taking full month billing approach rather than pro-rated
-- if a customer changes plan mid month, the highest cost plan will be used for that month



-- need first subscription start date to start monthly row generator from
with min_subscription_date as (
    
select

date_trunc('month', min(subscription_start_date)) as first_subscription_month

from 
analytics.dbt_mwong.int_subscriptions


)


-- generating monthly data from Jan 2024 until current month
, month_generator as (

select

date(dateadd(month, seq4(), m.first_subscription_month)) month_start
, last_day(date(dateadd(month, seq4(), m.first_subscription_month))) month_end

from table(generator(rowcount => 500))
cross join min_subscription_date m 
where dateadd(month, seq4(), m.first_subscription_month) < date_trunc('month', current_date())
)


-- gathering subscription plans
-- link with monthly data to generate one row per subscription per month
-- excluding pending 
, subscription_months as (

select

m.month_start
, m.month_end
, s.customer_id
, s.subscription_id
, s.plan_id
, s.subscription_status
, s.subscription_start_date
, s.subscription_end_date
, p.plan_name
, p.monthly_plan_cost

from analytics.dbt_mwong.int_subscriptions s
inner join analytics.dbt_mwong.int_plans p on s.plan_id = p.plan_id
inner join month_generator m on 
    
    -- only include months from when subscription starts, not any before
    m.month_end >= s.subscription_start_date 
    
    -- don't include months after subscription has ended
    -- need coalesce for active subs with no end date
    and m.month_start <= coalesce(s.subscription_end_date, current_date())
    
    -- datediff(month, s.subscription_start_date, m.month_start) calculates how many months have passed since subscription started
    -- add the months to the start date of the subscription to get renewal date for following months
    -- assume renewal happens on the same day each month
    -- then only include that month if renewal falls before end date (or until current date if still active)
    and dateadd(month, datediff(month, s.subscription_start_date, m.month_start), s.subscription_start_date)
        <
        coalesce(s.subscription_end_date, current_date())

where s.subscription_status <> 'pending'
order by 3
)


-- this is to help capture customers who change plan mid month
-- take the highest cost plan for that month
, ranked_monthly as (

select

*
, row_number() over (partition by customer_id, month_start order by monthly_plan_cost desc) rn_highest_plan

from subscription_months
)


select

customer_id
,month_start
--,month_end
--,subscription_id
--,plan_id
,plan_name
,monthly_plan_cost mrr

from ranked_monthly
where rn_highest_plan = 1
order by 1, 2
    )
;




  