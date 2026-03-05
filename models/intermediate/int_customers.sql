SELECT

customer_id
, initcap(split_part(trim(customer_name), ' ', 1)) as customer_first_name
, initcap(split_part(trim(customer_name), ' ', 2)) as customer_surname
, customer_email
, signup_at as customer_signup_timestamp
, date(signup_at) as customer_signup_date
, region_raw as customer_region
, marketing_source_raw as customer_marketing_source

from 
{{source('staging', 'stg_customers')}}