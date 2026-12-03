
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select shipper_company
from "northwind"."main_warehouse"."dim_shipper"
where shipper_company is null



  
  
      
    ) dbt_internal_test