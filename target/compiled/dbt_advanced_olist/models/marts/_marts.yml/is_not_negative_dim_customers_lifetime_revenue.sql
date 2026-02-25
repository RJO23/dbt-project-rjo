

select
    lifetime_revenue as failing_value,
    count(*) as row_count
from `rhys-project-485811`.`raw_olist_marts`.`dim_customers`
where lifetime_revenue < 0
group by 1

