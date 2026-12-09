-- Q2: ลูกค้า 5 อันดับแรกตามยอดขาย พร้อมบริษัท เมือง และจำนวนใบสั่งซื้อ
select
    c.company,
    c.city,
    count(distinct f.source_system || ':' || cast(f.order_id as varchar)) as orders,
    round(sum(f.net_amount), 2) as revenue
from main_warehouse.fact_sales f
join main_warehouse.dim_customer c
    on c.customer_key = f.customer_key
group by c.company, c.city
order by revenue desc
limit 5