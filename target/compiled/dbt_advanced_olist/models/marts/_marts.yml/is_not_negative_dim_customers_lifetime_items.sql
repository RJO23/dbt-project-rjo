

select
    lifetime_items as failing_value,
    count(*) as row_count
from `rhys-project-485811`.`raw_olist_marts`.`dim_customers`
where lifetime_items < 0
group by 1

