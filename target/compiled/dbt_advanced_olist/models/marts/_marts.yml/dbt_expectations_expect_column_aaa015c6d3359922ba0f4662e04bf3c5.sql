






    with grouped_expression as (
    select
        
        
    
  
( 1=1 and late_delivery_rate >= 0 and late_delivery_rate <= 100
)
 as expression


    from `rhys-project-485811`.`raw_olist_marts`.`dim_customers`
    

),
validation_errors as (

    select
        *
    from
        grouped_expression
    where
        not(expression = true)

)

select *
from validation_errors







