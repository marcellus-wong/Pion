
  create or replace   view analytics.dbt_mwong.int_subscriptions
  
  
  
  
  as (
    -- Subscription data has two data quality issues:
-- 1. some customers have multiple active subscriptions
-- 2. some subscriptions have overlapping start dates
-- Taking the approach that a customer can only have ONE active plan at a time
-- Fix: mark older subscriptions as cancelled, backfilling their end date (if empty) with the newer plan's start date


-- fixing spelling for cancelled
-- lowercase for keys and status
with base as (

select

lower(subscription_id) subscription_id
, customer_id
, lower(plan_id) plan_id
, case when lower(status_code) in ('canceled', 'cancelled') then 'cancelled' else lower(status_code) end subscription_status
, subscription_start_date
, subscription_end_date

from analytics.staging.stg_subscriptions
)


-- backfill end date on older subscriptions with start of most recent subscription
, base_ranked as (

select

*
, lead(subscription_start_date) over (partition by customer_id order by subscription_start_date asc, subscription_id asc) next_sub_start_date

from base
)

-- resolves duplicate active subscriptions
-- puts the old subscription as cancelled
, fix_subscriptions as (

select

subscription_id
, customer_id
, plan_id

-- put older plan as cancelled if an older sub exists AND that older plan date overlaps with the new plan start date
-- put older plan as cancelled if an older sub exists AND that older plan date is still running
, case when next_sub_start_date is not null and coalesce(subscription_end_date, current_date()) >= next_sub_start_date then 'cancelled'
       else subscription_status
       end subscription_status

, subscription_start_date

-- puts the start date of new plan as the end date of older plan
, case when next_sub_start_date is not null and coalesce(subscription_end_date, current_date()) >= next_sub_start_date then next_sub_start_date
       else subscription_end_date
       end subscription_end_date

from base_ranked

)

select * from fix_subscriptions
order by customer_id
  );

