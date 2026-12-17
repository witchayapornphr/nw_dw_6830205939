-- ยอดขายสุทธิต้องไม่ติดลบ

select source_system,
    order_id,
    quantity,
    unit_price,
    discount,
    net_amount
from "northwind"."main_warehouse"."fact_sales"
where net_amount < 0