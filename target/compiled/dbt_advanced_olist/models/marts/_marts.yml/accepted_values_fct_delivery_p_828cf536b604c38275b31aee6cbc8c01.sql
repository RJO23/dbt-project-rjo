
    
    

with all_values as (

    select
        delivery_category as value_field,
        count(*) as n_records

    from `rhys-project-485811`.`raw_olist_marts`.`fct_delivery_performance`
    group by delivery_category

)

select *
from all_values
where value_field not in (
    'Late','On Time','Processing/Unknown'
)


