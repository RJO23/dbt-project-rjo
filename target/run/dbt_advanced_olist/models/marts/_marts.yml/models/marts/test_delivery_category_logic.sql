-- Build actual result given inputs
with dbt_internal_unit_test_actual as (
  select
    `order_id`,`delivery_category`, '''actual''' as `actual_or_expected`
  from (
    

with  __dbt__cte__int_orders_enriched as (

-- Fixture for int_orders_enriched
select safe_cast(1 as STRING) as `order_id`, safe_cast('''delivered''' as STRING) as `order_status`, safe_cast(null as TIMESTAMP) as `ordered_at`, safe_cast(null as DATE) as `order_date`, safe_cast(null as TIMESTAMP) as `approved_at`, safe_cast(null as TIMESTAMP) as `shipped_at`, safe_cast('''2026-03-05''' as TIMESTAMP) as `delivered_at`, safe_cast('''2026-03-01''' as TIMESTAMP) as `estimated_delivery_at`, safe_cast(null as INT64) as `delivery_days`, safe_cast(null as BOOLEAN) as `is_late_delivery`, safe_cast(null as INT64) as `days_late`, safe_cast(null as STRING) as `customer_id`, safe_cast(null as STRING) as `customer_unique_id`, safe_cast(null as STRING) as `customer_city`, safe_cast(null as STRING) as `customer_state`, safe_cast(null as STRING) as `customer_region`, safe_cast(null as INT64) as `item_count`, safe_cast(null as INT64) as `unique_products`, safe_cast(null as NUMERIC) as `subtotal`, safe_cast(null as NUMERIC) as `freight_total`, safe_cast(null as NUMERIC) as `order_total`, safe_cast(null as NUMERIC) as `avg_item_price`, safe_cast(null as NUMERIC) as `max_item_price`, safe_cast(null as STRING) as `order_size_bucket`, safe_cast(null as INT64) as `order_year`, safe_cast(null as INT64) as `order_month`, safe_cast(null as INT64) as `order_quarter`, safe_cast(null as INT64) as `order_week`, safe_cast(null as INT64) as `order_day_of_week`, safe_cast(null as BOOLEAN) as `is_weekend`
union all
select safe_cast(2 as STRING) as `order_id`, safe_cast('''delivered''' as STRING) as `order_status`, safe_cast(null as TIMESTAMP) as `ordered_at`, safe_cast(null as DATE) as `order_date`, safe_cast(null as TIMESTAMP) as `approved_at`, safe_cast(null as TIMESTAMP) as `shipped_at`, safe_cast('''2026-03-01''' as TIMESTAMP) as `delivered_at`, safe_cast('''2026-03-05''' as TIMESTAMP) as `estimated_delivery_at`, safe_cast(null as INT64) as `delivery_days`, safe_cast(null as BOOLEAN) as `is_late_delivery`, safe_cast(null as INT64) as `days_late`, safe_cast(null as STRING) as `customer_id`, safe_cast(null as STRING) as `customer_unique_id`, safe_cast(null as STRING) as `customer_city`, safe_cast(null as STRING) as `customer_state`, safe_cast(null as STRING) as `customer_region`, safe_cast(null as INT64) as `item_count`, safe_cast(null as INT64) as `unique_products`, safe_cast(null as NUMERIC) as `subtotal`, safe_cast(null as NUMERIC) as `freight_total`, safe_cast(null as NUMERIC) as `order_total`, safe_cast(null as NUMERIC) as `avg_item_price`, safe_cast(null as NUMERIC) as `max_item_price`, safe_cast(null as STRING) as `order_size_bucket`, safe_cast(null as INT64) as `order_year`, safe_cast(null as INT64) as `order_month`, safe_cast(null as INT64) as `order_quarter`, safe_cast(null as INT64) as `order_week`, safe_cast(null as INT64) as `order_day_of_week`, safe_cast(null as BOOLEAN) as `is_weekend`
),  __dbt__cte__dim_customers as (

-- Fixture for dim_customers
select safe_cast(null as STRING) as `customer_key`, safe_cast(1 as STRING) as `customer_id`, safe_cast(null as STRING) as `customer_unique_id`, safe_cast(null as STRING) as `customer_city`, safe_cast(null as STRING) as `customer_state`, safe_cast(null as STRING) as `customer_zip_code`, safe_cast('''North''' as STRING) as `customer_region`, safe_cast(null as INT64) as `lifetime_orders`, safe_cast(null as NUMERIC) as `lifetime_revenue`, safe_cast(null as NUMERIC) as `avg_order_value`, safe_cast(null as NUMERIC) as `max_order_value`, safe_cast(null as INT64) as `lifetime_items`, safe_cast(null as DATE) as `first_order_date`, safe_cast(null as DATE) as `last_order_date`, safe_cast(null as INT64) as `customer_lifespan_days`, safe_cast(null as FLOAT64) as `avg_delivery_days`, safe_cast(null as INT64) as `late_deliveries`, safe_cast(null as STRING) as `customer_segment`, safe_cast(null as STRING) as `purchase_frequency`, safe_cast(null as FLOAT64) as `late_delivery_rate`, safe_cast(null as TIMESTAMP) as `_loaded_at`
union all
select safe_cast(null as STRING) as `customer_key`, safe_cast(2 as STRING) as `customer_id`, safe_cast(null as STRING) as `customer_unique_id`, safe_cast(null as STRING) as `customer_city`, safe_cast(null as STRING) as `customer_state`, safe_cast(null as STRING) as `customer_zip_code`, safe_cast('''South''' as STRING) as `customer_region`, safe_cast(null as INT64) as `lifetime_orders`, safe_cast(null as NUMERIC) as `lifetime_revenue`, safe_cast(null as NUMERIC) as `avg_order_value`, safe_cast(null as NUMERIC) as `max_order_value`, safe_cast(null as INT64) as `lifetime_items`, safe_cast(null as DATE) as `first_order_date`, safe_cast(null as DATE) as `last_order_date`, safe_cast(null as INT64) as `customer_lifespan_days`, safe_cast(null as FLOAT64) as `avg_delivery_days`, safe_cast(null as INT64) as `late_deliveries`, safe_cast(null as STRING) as `customer_segment`, safe_cast(null as STRING) as `purchase_frequency`, safe_cast(null as FLOAT64) as `late_delivery_rate`, safe_cast(null as TIMESTAMP) as `_loaded_at`
), orders as (
    select * from __dbt__cte__int_orders_enriched
),

customers as (
    select * from __dbt__cte__dim_customers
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
  ) _dbt_internal_unit_test_actual
),
-- Build expected result
dbt_internal_unit_test_expected as (
  select
    `order_id`, `delivery_category`, '''expected''' as `actual_or_expected`
  from (
    select safe_cast(1 as STRING) as `order_id`, safe_cast('''Late''' as STRING) as `delivery_category`
union all
select safe_cast(2 as STRING) as `order_id`, safe_cast('''On Time''' as STRING) as `delivery_category`
  ) _dbt_internal_unit_test_expected
)
-- Union actual and expected results
select * from dbt_internal_unit_test_actual
union all
select * from dbt_internal_unit_test_expected