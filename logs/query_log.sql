-- created_at: 2026-03-05T22:39:44.696918500+00:00
-- finished_at: 2026-03-05T22:39:44.755558200+00:00
-- elapsed: 58ms
-- outcome: success
-- dialect: snowflake
-- node_id: not available
-- query_id: 01c2d56f-0002-f6d1-0000-000335d2ee11
-- desc: execute adapter call
show terse schemas in database analytics
    limit 10000
/* {"app": "dbt", "connection_name": "", "dbt_version": "2.0.0", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-05T22:39:45.212060400+00:00
-- finished_at: 2026-03-05T22:39:45.279045600+00:00
-- elapsed: 66ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.pion.int_subscriptions
-- query_id: 01c2d56f-0002-f653-0000-000335d2bf81
-- desc: get_relation > list_relations call
SHOW OBJECTS IN SCHEMA "ANALYTICS"."DBT_MWONG" LIMIT 10000;
-- created_at: 2026-03-05T22:39:45.364967800+00:00
-- finished_at: 2026-03-05T22:39:45.434968300+00:00
-- elapsed: 70ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.pion.int_plans
-- query_id: 01c2d56f-0002-f653-0000-000335d2bf85
-- desc: get_relation > list_relations call
SHOW OBJECTS IN SCHEMA "ANALYTICS"."DBT_MWONG" LIMIT 10000;
-- created_at: 2026-03-05T22:39:45.281936600+00:00
-- finished_at: 2026-03-05T22:39:45.562979800+00:00
-- elapsed: 281ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.pion.int_subscriptions
-- query_id: 01c2d56f-0002-f6d1-0000-000335d2ee15
-- desc: execute adapter call
create or replace   view analytics.dbt_mwong.int_subscriptions
  
  
  
  
  as (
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
analytics.staging.stg_subscriptions
  )
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.pion.int_subscriptions", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-05T22:39:45.437435500+00:00
-- finished_at: 2026-03-05T22:39:45.599071200+00:00
-- elapsed: 161ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.pion.int_plans
-- query_id: 01c2d56f-0002-f6d1-0000-000335d2ee19
-- desc: execute adapter call
create or replace   view analytics.dbt_mwong.int_plans
  
  
  
  
  as (
    SELECT

lower(plan_id) plan_id
, plan_name
, monthly_cost monthly_plan_cost

from 
analytics.staging.stg_plans
  )
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.pion.int_plans", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-05T22:39:45.578003300+00:00
-- finished_at: 2026-03-05T22:39:45.648845700+00:00
-- elapsed: 70ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.pion.int_customers
-- query_id: 01c2d56f-0002-f653-0000-000335d2bf89
-- desc: get_relation > list_relations call
SHOW OBJECTS IN SCHEMA "ANALYTICS"."DBT_MWONG" LIMIT 10000;
-- created_at: 2026-03-05T22:39:45.651511300+00:00
-- finished_at: 2026-03-05T22:39:45.827097800+00:00
-- elapsed: 175ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.pion.int_customers
-- query_id: 01c2d56f-0002-f6d1-0000-000335d2ee1d
-- desc: execute adapter call
create or replace   view analytics.dbt_mwong.int_customers
  
  
  
  
  as (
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
analytics.staging.stg_customers
  )
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.pion.int_customers", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-05T22:39:45.832163700+00:00
-- finished_at: 2026-03-05T22:39:46.680692500+00:00
-- elapsed: 848ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.pion.dim_customers
-- query_id: 01c2d56f-0002-f653-0000-000335d2bf8d
-- desc: execute adapter call
create or replace transient  table analytics.dbt_mwong.dim_customers
    
    
    
    as (with plan_subscription as (
    
SELECT
s.*
, p.plan_name
, p.monthly_plan_cost

from
analytics.dbt_mwong.int_subscriptions s
inner join analytics.dbt_mwong.int_plans p on s.plan_id = p.plan_id

)





select 
c.customer_id
, customer_first_name
, customer_surname
, customer_email
, customer_signup_timestamp
from 
analytics.dbt_mwong.int_customers c 
left join plan_subscription p on c.customer_id = p.customer_id


-- split customer_name out in first and surname?
-- emaiil is fine
-- sum monthly cost? need to calc how long they've been a member for
    )

/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.pion.dim_customers", "profile_name": "default", "target_name": "dev"} */;
