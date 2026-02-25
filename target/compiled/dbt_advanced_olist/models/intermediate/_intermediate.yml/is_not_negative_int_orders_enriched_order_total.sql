

select
    order_total as failing_value,
    count(*) as row_count
from `rhys-project-485811`.`raw_olist_intermediate`.`int_orders_enriched`
where order_total < 0
group by 1

