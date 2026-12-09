-- Q4: สินค้าขายดี 5 อันดับแรกตามยอดขาย
select
    p.product_name,
    p.category,
    sum(f.quantity) as quantity,
    round(sum(f.net_amount), 2) as revenue
from main_warehouse.fact_sales f
join main_warehouse.dim_product p
    on p.product_key = f.product_key
group by p.product_name, p.category
order by revenue desc
limit 5
