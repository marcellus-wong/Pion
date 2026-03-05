SELECT
*
from 
{{ref('int_customers')}}
WHERE customer_signup_date > CURRENT_DATE() -- can be >= depending on the refresh schedule of data