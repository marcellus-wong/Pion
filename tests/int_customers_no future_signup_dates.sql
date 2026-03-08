-- customer cannot sign up in the future

SELECT

customer_id
, customer_signup_date

from 
{{ref('int_customers')}}
WHERE customer_signup_date > CURRENT_DATE() -- can be >= depending on the refresh schedule of data