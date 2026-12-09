-- Q5: จำนวนใบสั่งซื้อและยอดขายของบริษัทขนส่งแต่ละราย
select
    s.shipper_company,
    count(distinct f.source_system || ':' || cast(f.order_id as varchar)) as orders,
    round(sum(f.net_amount), 2) as revenue
from main_warehouse.fact_sales f
join main_warehouse.dim_shipper s
    on s.shipper_key = f.shipper_key
group by s.shipper_company
order by revenue desc