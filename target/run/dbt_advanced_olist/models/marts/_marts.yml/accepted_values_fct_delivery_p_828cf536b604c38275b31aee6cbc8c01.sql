
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
        select *
        from `rhys-project-485811`.`raw_olist_dbt_test__audit`.`accepted_values_fct_delivery_p_828cf536b604c38275b31aee6cbc8c01`
    
      
    ) dbt_internal_test