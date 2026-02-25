
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
        select *
        from `rhys-project-485811`.`raw_olist_dbt_test__audit`.`dbt_expectations_source_expect_6c7908a69ef8e827e38ab27047049956`
    
      
    ) dbt_internal_test