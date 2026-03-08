-- 

select 

customer_id
, month_start
, mrr 

from analytics.dbt_mwong.fct_mrr_monthly
where mrr < 0