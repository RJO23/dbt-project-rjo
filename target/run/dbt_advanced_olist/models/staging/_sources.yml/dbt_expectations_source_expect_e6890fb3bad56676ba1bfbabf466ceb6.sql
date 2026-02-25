
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
        select *
        from `rhys-project-485811`.`raw_olist_dbt_test__audit`.`dbt_expectations_source_expect_e6890fb3bad56676ba1bfbabf466ceb6`
    
      
    ) dbt_internal_test