
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
        select *
        from `rhys-project-485811`.`raw_olist_dbt_test__audit`.`relationships_fct_delivery_per_ce2fcd1eae20f06dd39b5caa31414ecc`
    
      
    ) dbt_internal_test