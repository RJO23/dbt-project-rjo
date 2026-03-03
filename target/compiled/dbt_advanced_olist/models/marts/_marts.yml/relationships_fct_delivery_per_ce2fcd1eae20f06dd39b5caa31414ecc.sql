
    
    

with child as (
    select customer_id as from_field
    from `rhys-project-485811`.`raw_olist_marts`.`fct_delivery_performance`
    where customer_id is not null
),

parent as (
    select customer_id as to_field
    from `rhys-project-485811`.`raw_olist_marts`.`dim_customers`
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null


