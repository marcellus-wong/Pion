-- This test ensures that there is only one row per customer per month for fct_mrr_monthly

select 

customer_id
, month_start
, count(*) row_count

from {{ref('fct_mrr_monthly')}}
group by 1,2
having count(*) > 1