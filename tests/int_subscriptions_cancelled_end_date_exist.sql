-- cancelled subscriptions have an end date

SELECT

customer_id
, subscription_id
, subscription_end_date

from 
{{ref('int_subscriptions')}}
WHERE subscription_status = 'cancelled'
AND subscription_end_date IS NULL -- cancelled subscriptions should have end date