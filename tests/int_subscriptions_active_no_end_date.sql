SELECT
*
from 
{{ref('int_subscriptions')}}
WHERE subscription_status = 'active'
AND subscription_end_date < CURRENT_DATE() -- active subscriptions should not have an end date in the past