

select
    late_deliveries as failing_value,
    count(*) as row_count
from `rhys-project-485811`.`raw_olist_marts`.`dim_customers`
where late_deliveries < 0
group by 1

