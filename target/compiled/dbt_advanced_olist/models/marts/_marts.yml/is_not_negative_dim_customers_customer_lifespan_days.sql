

select
    customer_lifespan_days as failing_value,
    count(*) as row_count
from `rhys-project-485811`.`raw_olist_marts`.`dim_customers`
where customer_lifespan_days < 0
group by 1

