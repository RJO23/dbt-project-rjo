

select
    lifetime_orders as failing_value,
    count(*) as row_count
from `rhys-project-485811`.`raw_olist_marts`.`dim_customers`
where lifetime_orders < 0
group by 1

