-- 

select 

customer_id
, month_start
, mrr 

from {{ref('fct_mrr_monthly')}}
where mrr < 0