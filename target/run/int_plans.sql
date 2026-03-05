
  create or replace   view analytics.dbt_mwong.int_plans
  
  
  
  
  as (
    SELECT

lower(plan_id) plan_id
, plan_name
, monthly_cost monthly_plan_cost

from 
analytics.staging.stg_plans
  );

