SELECT
*
from 
{{ref('int_subscriptions')}}
WHERE subscription_status = 'cancelled'
AND subscription_end_date IS NULL -- cancelled subscriptions should have end date