
    
    

select
    customer_email as unique_field,
    count(*) as n_records

from analytics.dbt_mwong.int_customers
where customer_email is not null
group by customer_email
having count(*) > 1


