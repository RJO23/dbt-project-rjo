
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
        select *
        from `rhys-project-485811`.`raw_olist_dbt_test__audit`.`dbt_expectations_source_expect_1bc1465a66b968ebb0c51d54418c5465`
    
      
    ) dbt_internal_test