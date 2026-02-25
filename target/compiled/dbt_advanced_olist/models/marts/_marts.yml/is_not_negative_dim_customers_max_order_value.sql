

select
    max_order_value as failing_value,
    count(*) as row_count
from `rhys-project-485811`.`raw_olist_marts`.`dim_customers`
where max_order_value < 0
group by 1

