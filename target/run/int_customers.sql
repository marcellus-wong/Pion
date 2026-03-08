
  create or replace   view analytics.dbt_mwong.int_customers
  
  
  
  
  as (
    -- Splitting customer name into first and sceond name for CRM campaigns
-- Transforms None in region to NULL


SELECT

customer_id
, initcap(split_part(trim(customer_name), ' ', 1)) as customer_first_name
, initcap(split_part(trim(customer_name), ' ', 2)) as customer_surname
, customer_email
, signup_at as customer_signup_timestamp
, date(signup_at) as customer_signup_date
, nullif(region_raw, 'None') as customer_region
, marketing_source_raw as customer_marketing_source

from 
analytics.staging.stg_customers
  );

