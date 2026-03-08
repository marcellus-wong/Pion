-- total churned customers in May 2024 split by region

select
    
customer_region
,count(*) as churned_customers

from {{ ref('dim_customers') }}
where last_churn_date >= DATE('2024-05-01') and last_churn_date < DATE('2024-06-01')
group by 1
order by 2 desc







-- most popular first plan

/*
select

first_tier_plan
, count(customer_id) customers

from {{ref('dim_customers')}}
group by 1
order by 2 desc
*/





-- customers, ltv and average ltv per customer by marketing source
/*
select

customer_marketing_source
, count(customer_id) as customers
, sum(ltv) as total_ltv
, avg(ltv) as avg_ltv_per_customer

from {{ ref('dim_customers') }}
group by 1
order by total_ltv desc
*/






-- monthly revenue and customer trends
/*
select

month_start
, sum(mrr) as total_mrr
, count(distinct customer_id) total_customers
, ROUND(sum(mrr)  / count(distinct customer_id),2) average_mrr_per_customer

from {{ ref('fct_mrr_monthly') }}
group by 1
order by 1
*/

