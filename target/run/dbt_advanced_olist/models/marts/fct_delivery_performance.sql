
  
    

    create or replace table `rhys-project-485811`.`raw_olist_marts`.`fct_delivery_performance`
      
    partition by order_date
    cluster by customer_region, is_late_delivery

    
    OPTIONS()
    as (
      

with orders as (
    select * from `rhys-project-485811`.`raw_olist_intermediate`.`int_orders_enriched`
),

customers as (
    select * from `rhys-project-485811`.`raw_olist_marts`.`dim_customers`
),

final as (
    select 
        -- Primary & Foreign Keys
        o.order_id,
        o.customer_id,
        
        -- Core Attributes
        cast(o.order_date as date) as order_date,
        c.customer_region,
        o.order_size_bucket,
        o.order_status,
        
        -- Delivery Metrics (Converting the _at timestamps to _date)
        cast(o.estimated_delivery_at as date) as estimated_delivery_date,
        cast(o.delivered_at as date) as actual_delivery_date,
        date_diff(cast(o.delivered_at as date), cast(o.order_date as date), day) as delivery_days,
        
        -- Logic: Is it late?
        case 
            when cast(o.delivered_at as date) > cast(o.estimated_delivery_at as date) then true
            else false 
        end as is_late_delivery,
        
        -- Logic: How many days late?
        case 
            when cast(o.delivered_at as date) > cast(o.estimated_delivery_at as date) 
            then date_diff(cast(o.delivered_at as date), cast(o.estimated_delivery_at as date), day)
            else 0 
        end as days_late,
        
        -- Derived Metrics
        case 
            when cast(o.delivered_at as date) > cast(o.estimated_delivery_at as date) then 1
            else 0 
        end as late_delivery_flag,
        
        case
            when cast(o.delivered_at as date) > cast(o.estimated_delivery_at as date) then 'Late'
            when cast(o.delivered_at as date) <= cast(o.estimated_delivery_at as date) and o.order_status = 'delivered' then 'On Time'
            else 'Processing/Unknown'
        end as delivery_category

    from orders o
    left join customers c on o.customer_id = c.customer_id
)

select * from final
    );
  