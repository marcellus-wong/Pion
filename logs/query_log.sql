-- created_at: 2026-03-08T16:28:15.138599100+00:00
-- finished_at: 2026-03-08T16:28:15.182462600+00:00
-- elapsed: 43ms
-- outcome: success
-- dialect: snowflake
-- node_id: not available
-- query_id: 01c2e4dc-0002-fa77-0003-35d20002f30e
-- desc: Get table schema
describe table "ANALYTICS"."DBT_MWONG"."DIM_CUSTOMERS";
-- created_at: 2026-03-08T16:28:15.150655900+00:00
-- finished_at: 2026-03-08T16:28:15.213262100+00:00
-- elapsed: 62ms
-- outcome: success
-- dialect: snowflake
-- node_id: not available
-- query_id: 01c2e4dc-0002-fa0f-0003-35d20002cbd2
-- desc: Get table schema
describe table "ANALYTICS"."DBT_MWONG"."FCT_MRR_MONTHLY";
-- created_at: 2026-03-08T16:28:15.190769500+00:00
-- finished_at: 2026-03-08T16:28:15.242842+00:00
-- elapsed: 52ms
-- outcome: success
-- dialect: snowflake
-- node_id: not available
-- query_id: 01c2e4dc-0002-fa0f-0003-35d20002cbd6
-- desc: Get table schema
describe table "ANALYTICS"."DBT_MWONG"."INT_CUSTOMERS";
-- created_at: 2026-03-08T16:28:15.243125900+00:00
-- finished_at: 2026-03-08T16:28:15.280492900+00:00
-- elapsed: 37ms
-- outcome: success
-- dialect: snowflake
-- node_id: not available
-- query_id: 01c2e4dc-0002-fa77-0003-35d20002f312
-- desc: Get table schema
describe table "ANALYTICS"."DBT_MWONG"."INT_SUBSCRIPTIONS";
-- created_at: 2026-03-08T16:28:15.213543+00:00
-- finished_at: 2026-03-08T16:28:15.307813500+00:00
-- elapsed: 94ms
-- outcome: success
-- dialect: snowflake
-- node_id: not available
-- query_id: 01c2e4dc-0002-fa77-0003-35d20002f316
-- desc: Get table schema
describe table "ANALYTICS"."DBT_MWONG"."INT_PLANS";
-- created_at: 2026-03-08T16:28:15.723519500+00:00
-- finished_at: 2026-03-08T16:28:15.774186900+00:00
-- elapsed: 50ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.not_null_dim_customers_ltv.0a1ab4553c
-- query_id: 01c2e4dc-0002-fa77-0003-35d20002f31e
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select ltv
from analytics.dbt_mwong.dim_customers
where ltv is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.not_null_dim_customers_ltv.0a1ab4553c", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.722911800+00:00
-- finished_at: 2026-03-08T16:28:15.832078300+00:00
-- elapsed: 109ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.not_null_int_subscriptions_subscription_id.c1fd4ee0c1
-- query_id: 01c2e4dc-0002-fa77-0003-35d20002f31a
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select subscription_id
from analytics.dbt_mwong.int_subscriptions
where subscription_id is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.not_null_int_subscriptions_subscription_id.c1fd4ee0c1", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.751821700+00:00
-- finished_at: 2026-03-08T16:28:15.833451700+00:00
-- elapsed: 81ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.unique_int_plans_plan_id.955efa88dd
-- query_id: 01c2e4dc-0002-fa77-0003-35d20002f322
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    plan_id as unique_field,
    count(*) as n_records

from analytics.dbt_mwong.int_plans
where plan_id is not null
group by plan_id
having count(*) > 1



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.unique_int_plans_plan_id.955efa88dd", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.770826400+00:00
-- finished_at: 2026-03-08T16:28:15.833507700+00:00
-- elapsed: 62ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.fct_mrr_monthly_one_customer_per_month.b8ee6fd920
-- query_id: 01c2e4dc-0002-fa77-0003-35d20002f332
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  -- This test ensures that there is only one row per customer per month for fct_mrr_monthly

select 

customer_id
, month_start
, count(*) row_count

from analytics.dbt_mwong.fct_mrr_monthly
group by 1,2
having count(*) > 1
  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.fct_mrr_monthly_one_customer_per_month.b8ee6fd920", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.775761100+00:00
-- finished_at: 2026-03-08T16:28:15.833546100+00:00
-- elapsed: 57ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.not_null_int_customers_customer_signup_date.637d8b1395
-- query_id: 01c2e4dc-0002-fa77-0003-35d20002f336
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select customer_signup_date
from analytics.dbt_mwong.int_customers
where customer_signup_date is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.not_null_int_customers_customer_signup_date.637d8b1395", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.777117400+00:00
-- finished_at: 2026-03-08T16:28:15.835191100+00:00
-- elapsed: 58ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.not_null_fct_mrr_monthly_month_start.5e2f85a9ea
-- query_id: 01c2e4dc-0002-fa77-0003-35d20002f33a
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select month_start
from analytics.dbt_mwong.fct_mrr_monthly
where month_start is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.not_null_fct_mrr_monthly_month_start.5e2f85a9ea", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.762043500+00:00
-- finished_at: 2026-03-08T16:28:15.835291800+00:00
-- elapsed: 73ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.not_null_int_subscriptions_subscription_status.11a476da31
-- query_id: 01c2e4dc-0002-fa77-0003-35d20002f326
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select subscription_status
from analytics.dbt_mwong.int_subscriptions
where subscription_status is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.not_null_int_subscriptions_subscription_status.11a476da31", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.770430700+00:00
-- finished_at: 2026-03-08T16:28:15.836401200+00:00
-- elapsed: 65ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.not_null_int_subscriptions_subscription_start_date.f757dd47f5
-- query_id: 01c2e4dc-0002-fa77-0003-35d20002f32e
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select subscription_start_date
from analytics.dbt_mwong.int_subscriptions
where subscription_start_date is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.not_null_int_subscriptions_subscription_start_date.f757dd47f5", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.767818500+00:00
-- finished_at: 2026-03-08T16:28:15.836401200+00:00
-- elapsed: 68ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.accepted_values_dim_customers_7a7c4830da47b26c73330f5a336073f5.721b1e378a
-- query_id: 01c2e4dc-0002-fa77-0003-35d20002f32a
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        current_subscription_status as value_field,
        count(*) as n_records

    from analytics.dbt_mwong.dim_customers
    group by current_subscription_status

)

select *
from all_values
where value_field not in (
    'active','cancelled','pending'
)



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.accepted_values_dim_customers_7a7c4830da47b26c73330f5a336073f5.721b1e378a", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.765760400+00:00
-- finished_at: 2026-03-08T16:28:15.853700400+00:00
-- elapsed: 87ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.not_null_dim_customers_customer_id.dd91cd1c8d
-- query_id: 01c2e4dc-0002-fa0f-0003-35d20002cbda
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select customer_id
from analytics.dbt_mwong.dim_customers
where customer_id is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.not_null_dim_customers_customer_id.dd91cd1c8d", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.768985100+00:00
-- finished_at: 2026-03-08T16:28:15.878005100+00:00
-- elapsed: 109ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.int_subscriptions_active_no_end_date.4336c4a865
-- query_id: 01c2e4dc-0002-fa0f-0003-35d20002cbde
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  -- ensures any active susbcription does not have an end date

SELECT

customer_id
, subscription_id
, subscription_end_date

from 
analytics.dbt_mwong.int_subscriptions
WHERE subscription_status = 'active'
AND subscription_end_date IS NOT NULL
  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.int_subscriptions_active_no_end_date.4336c4a865", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.825481300+00:00
-- finished_at: 2026-03-08T16:28:15.884091100+00:00
-- elapsed: 58ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.fct_mrr_monthly_no_negative_mrr.17f9b4364c
-- query_id: 01c2e4dc-0002-fa77-0003-35d20002f346
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  -- 

select 

customer_id
, month_start
, mrr 

from analytics.dbt_mwong.fct_mrr_monthly
where mrr < 0
  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.fct_mrr_monthly_no_negative_mrr.17f9b4364c", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.824531100+00:00
-- finished_at: 2026-03-08T16:28:15.890515400+00:00
-- elapsed: 65ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.accepted_values_int_customers_0860dbf08847e010062c898b0c7dc209.d0b736e582
-- query_id: 01c2e4dc-0002-fa77-0003-35d20002f352
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        customer_marketing_source as value_field,
        count(*) as n_records

    from analytics.dbt_mwong.int_customers
    group by customer_marketing_source

)

select *
from all_values
where value_field not in (
    'referral','paid_social','google_ads','organic'
)



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.accepted_values_int_customers_0860dbf08847e010062c898b0c7dc209.d0b736e582", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.824468400+00:00
-- finished_at: 2026-03-08T16:28:15.891902100+00:00
-- elapsed: 67ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.unique_int_customers_customer_id.f1ce7cb515
-- query_id: 01c2e4dc-0002-fa77-0003-35d20002f34a
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    customer_id as unique_field,
    count(*) as n_records

from analytics.dbt_mwong.int_customers
where customer_id is not null
group by customer_id
having count(*) > 1



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.unique_int_customers_customer_id.f1ce7cb515", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.825901900+00:00
-- finished_at: 2026-03-08T16:28:15.896760100+00:00
-- elapsed: 70ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.unique_int_customers_customer_email.b7bdc588d4
-- query_id: 01c2e4dc-0002-fa77-0003-35d20002f33e
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    customer_email as unique_field,
    count(*) as n_records

from analytics.dbt_mwong.int_customers
where customer_email is not null
group by customer_email
having count(*) > 1



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.unique_int_customers_customer_email.b7bdc588d4", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.824830+00:00
-- finished_at: 2026-03-08T16:28:15.898395500+00:00
-- elapsed: 73ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.not_null_int_customers_customer_email.23d6cf7413
-- query_id: 01c2e4dc-0002-fa77-0003-35d20002f34e
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select customer_email
from analytics.dbt_mwong.int_customers
where customer_email is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.not_null_int_customers_customer_email.23d6cf7413", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.777132900+00:00
-- finished_at: 2026-03-08T16:28:15.898507900+00:00
-- elapsed: 121ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.int_subscriptions_one_active_sub_per_customer.9ae1365a34
-- query_id: 01c2e4dc-0002-fa77-0003-35d20002f342
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  -- at most one active subscription for each customer

select

customer_id
, count(*) active_subscription_count

from analytics.dbt_mwong.int_subscriptions
where subscription_status = 'active'
group by customer_id
having count(*) > 1
  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.int_subscriptions_one_active_sub_per_customer.9ae1365a34", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.824826500+00:00
-- finished_at: 2026-03-08T16:28:15.898521400+00:00
-- elapsed: 73ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.not_null_fct_mrr_monthly_mrr.e4631cd520
-- query_id: 01c2e4dc-0002-fa0f-0003-35d20002cbfa
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select mrr
from analytics.dbt_mwong.fct_mrr_monthly
where mrr is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.not_null_fct_mrr_monthly_mrr.e4631cd520", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.827332300+00:00
-- finished_at: 2026-03-08T16:28:15.899759100+00:00
-- elapsed: 72ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.dim_customers_no_negative_LTV.fcbbf84d33
-- query_id: 01c2e4dc-0002-fa0f-0003-35d20002cc12
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
select 

customer_id
, ltv

from analytics.dbt_mwong.dim_customers
where ltv < 0
  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.dim_customers_no_negative_LTV.fcbbf84d33", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.840620500+00:00
-- finished_at: 2026-03-08T16:28:15.899776400+00:00
-- elapsed: 59ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.not_null_int_subscriptions_customer_id.8110f9483f
-- query_id: 01c2e4dc-0002-fa77-0003-35d20002f356
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select customer_id
from analytics.dbt_mwong.int_subscriptions
where customer_id is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.not_null_int_subscriptions_customer_id.8110f9483f", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.777520700+00:00
-- finished_at: 2026-03-08T16:28:15.907995300+00:00
-- elapsed: 130ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.not_null_int_plans_plan_id.31c96db957
-- query_id: 01c2e4dc-0002-fa0f-0003-35d20002cbe2
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select plan_id
from analytics.dbt_mwong.int_plans
where plan_id is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.not_null_int_plans_plan_id.31c96db957", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.827337+00:00
-- finished_at: 2026-03-08T16:28:15.912494900+00:00
-- elapsed: 85ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.not_null_int_plans_monthly_plan_cost.60cf800549
-- query_id: 01c2e4dc-0002-fa0f-0003-35d20002cbf2
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select monthly_plan_cost
from analytics.dbt_mwong.int_plans
where monthly_plan_cost is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.not_null_int_plans_monthly_plan_cost.60cf800549", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.826827+00:00
-- finished_at: 2026-03-08T16:28:15.917464700+00:00
-- elapsed: 90ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.accepted_values_int_plans_plan_name__Basic__Pro__Enterprise.89cf6f7806
-- query_id: 01c2e4dc-0002-fa0f-0003-35d20002cbee
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        plan_name as value_field,
        count(*) as n_records

    from analytics.dbt_mwong.int_plans
    group by plan_name

)

select *
from all_values
where value_field not in (
    'Basic','Pro','Enterprise'
)



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.accepted_values_int_plans_plan_name__Basic__Pro__Enterprise.89cf6f7806", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.826746100+00:00
-- finished_at: 2026-03-08T16:28:15.918882100+00:00
-- elapsed: 92ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.unique_dim_customers_customer_id.15c9f1e2fd
-- query_id: 01c2e4dc-0002-fa0f-0003-35d20002cbe6
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    customer_id as unique_field,
    count(*) as n_records

from analytics.dbt_mwong.dim_customers
where customer_id is not null
group by customer_id
having count(*) > 1



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.unique_dim_customers_customer_id.15c9f1e2fd", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.827315+00:00
-- finished_at: 2026-03-08T16:28:15.920212300+00:00
-- elapsed: 92ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.not_null_int_customers_customer_id.ff6b6d8f00
-- query_id: 01c2e4dc-0002-fa0f-0003-35d20002cbf6
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select customer_id
from analytics.dbt_mwong.int_customers
where customer_id is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.not_null_int_customers_customer_id.ff6b6d8f00", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.825882500+00:00
-- finished_at: 2026-03-08T16:28:15.920219800+00:00
-- elapsed: 94ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.accepted_values_int_subscripti_7ff7890d107b24c8554170773bff8738.f2023c4bd9
-- query_id: 01c2e4dc-0002-fa0f-0003-35d20002cbea
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        subscription_status as value_field,
        count(*) as n_records

    from analytics.dbt_mwong.int_subscriptions
    group by subscription_status

)

select *
from all_values
where value_field not in (
    'pending','active','cancelled'
)



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.accepted_values_int_subscripti_7ff7890d107b24c8554170773bff8738.f2023c4bd9", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.846596100+00:00
-- finished_at: 2026-03-08T16:28:15.920221400+00:00
-- elapsed: 73ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.accepted_values_dim_customers_c3e144f1e729b9a879accb6fdc3f7073.765e9263ce
-- query_id: 01c2e4dc-0002-fa77-0003-35d20002f35a
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        highest_tier_plan as value_field,
        count(*) as n_records

    from analytics.dbt_mwong.dim_customers
    group by highest_tier_plan

)

select *
from all_values
where value_field not in (
    'Basic','Pro','Enterprise'
)



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.accepted_values_dim_customers_c3e144f1e729b9a879accb6fdc3f7073.765e9263ce", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.844555100+00:00
-- finished_at: 2026-03-08T16:28:15.920217600+00:00
-- elapsed: 75ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.not_null_fct_mrr_monthly_plan_name.073e43224d
-- query_id: 01c2e4dc-0002-fa0f-0003-35d20002cc16
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select plan_name
from analytics.dbt_mwong.fct_mrr_monthly
where plan_name is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.not_null_fct_mrr_monthly_plan_name.073e43224d", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.847814700+00:00
-- finished_at: 2026-03-08T16:28:15.925337100+00:00
-- elapsed: 77ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.accepted_values_fct_mrr_monthl_abfc8ab15dacd4fd12045baf70ac462e.efa54dc0e1
-- query_id: 01c2e4dc-0002-fa0f-0003-35d20002cc26
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        plan_name as value_field,
        count(*) as n_records

    from analytics.dbt_mwong.fct_mrr_monthly
    group by plan_name

)

select *
from all_values
where value_field not in (
    'Basic','Pro','Enterprise'
)



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.accepted_values_fct_mrr_monthl_abfc8ab15dacd4fd12045baf70ac462e.efa54dc0e1", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.842579700+00:00
-- finished_at: 2026-03-08T16:28:15.926711500+00:00
-- elapsed: 84ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.ltv_matches_mrr.e28eadebd1
-- query_id: 01c2e4dc-0002-fa0f-0003-35d20002cc1e
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  -- This test will ensure that LTV from dim_customers and total MRR from fct_mrr_monthly are aligned

with total_mrr as (
    
select 

customer_id
, sum(MRR) total_MRR

from analytics.dbt_mwong.fct_mrr_monthly
group by 1
)


select 

c.customer_id
, c.LTV 
, tm.total_MRR
, (tm.total_MRR - c.LTV) discrepnacy

from analytics.dbt_mwong.dim_customers c
left join total_mrr tm on c.customer_id = tm.customer_id
where abs(tm.total_MRR - c.LTV) > 0

  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.ltv_matches_mrr.e28eadebd1", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.824468400+00:00
-- finished_at: 2026-03-08T16:28:15.929627+00:00
-- elapsed: 105ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.int_subscriptions_cancelled_end_date_exist.fa6dec2f47
-- query_id: 01c2e4dc-0002-fa0f-0003-35d20002cbfe
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  -- cancelled subscriptions have an end date

SELECT

customer_id
, subscription_id
, subscription_end_date

from 
analytics.dbt_mwong.int_subscriptions
WHERE subscription_status = 'cancelled'
AND subscription_end_date IS NULL -- cancelled subscriptions should have end date
  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.int_subscriptions_cancelled_end_date_exist.fa6dec2f47", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.824984800+00:00
-- finished_at: 2026-03-08T16:28:15.932846800+00:00
-- elapsed: 107ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.int_customers_no future_signup_dates.70a6189904
-- query_id: 01c2e4dc-0002-fa0f-0003-35d20002cc0a
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  -- customer cannot sign up in the future

SELECT

customer_id
, customer_signup_date

from 
analytics.dbt_mwong.int_customers
WHERE customer_signup_date > CURRENT_DATE() -- can be >= depending on the refresh schedule of data
  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.int_customers_no future_signup_dates.70a6189904", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.824479100+00:00
-- finished_at: 2026-03-08T16:28:15.934015200+00:00
-- elapsed: 109ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.not_null_int_subscriptions_plan_id.0e90c2c277
-- query_id: 01c2e4dc-0002-fa0f-0003-35d20002cc06
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select plan_id
from analytics.dbt_mwong.int_subscriptions
where plan_id is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.not_null_int_subscriptions_plan_id.0e90c2c277", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.825072300+00:00
-- finished_at: 2026-03-08T16:28:15.935324900+00:00
-- elapsed: 110ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.not_null_int_customers_customer_first_name.0a3317f152
-- query_id: 01c2e4dc-0002-fa0f-0003-35d20002cc02
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select customer_first_name
from analytics.dbt_mwong.int_customers
where customer_first_name is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.not_null_int_customers_customer_first_name.0a3317f152", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.824587+00:00
-- finished_at: 2026-03-08T16:28:15.950990400+00:00
-- elapsed: 126ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.relationships_int_subscription_81c914a20021e7b21faae7e0b4b8e983.4a4e57b530
-- query_id: 01c2e4dc-0002-fa0f-0003-35d20002cc0e
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with child as (
    select plan_id as from_field
    from analytics.dbt_mwong.int_subscriptions
    where plan_id is not null
),

parent as (
    select plan_id as to_field
    from analytics.dbt_mwong.int_plans
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.relationships_int_subscription_81c914a20021e7b21faae7e0b4b8e983.4a4e57b530", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.848508600+00:00
-- finished_at: 2026-03-08T16:28:15.951984400+00:00
-- elapsed: 103ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.unique_int_subscriptions_subscription_id.29c03477d6
-- query_id: 01c2e4dc-0002-fa0f-0003-35d20002cc22
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    subscription_id as unique_field,
    count(*) as n_records

from analytics.dbt_mwong.int_subscriptions
where subscription_id is not null
group by subscription_id
having count(*) > 1



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.unique_int_subscriptions_subscription_id.29c03477d6", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2026-03-08T16:28:15.840692500+00:00
-- finished_at: 2026-03-08T16:28:16.011918200+00:00
-- elapsed: 171ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.pion.relationships_int_subscription_354998381b84116cb23db71c705344ca.b3dd519aa5
-- query_id: 01c2e4dc-0002-fa0f-0003-35d20002cc1a
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with child as (
    select customer_id as from_field
    from analytics.dbt_mwong.int_subscriptions
    where customer_id is not null
),

parent as (
    select customer_id as to_field
    from analytics.dbt_mwong.int_customers
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.pion.relationships_int_subscription_354998381b84116cb23db71c705344ca.b3dd519aa5", "profile_name": "default", "target_name": "dev"} */;
