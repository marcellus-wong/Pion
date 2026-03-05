SELECT

lower(plan_id) plan_id
, plan_name
, monthly_cost monthly_plan_cost

from 
{{source('staging', 'stg_plans')}}