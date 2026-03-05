SELECT

lower(subscription_id) subscription_id
, customer_id
, lower(plan_id) plan_id
, CASE WHEN status_code IN ('canceled', 'cancelled') THEN 'cancelled'
       ELSE status_code
    END subscription_status
, subscription_start_date
, subscription_end_date

from 
{{source('staging', 'stg_subscriptions')}}