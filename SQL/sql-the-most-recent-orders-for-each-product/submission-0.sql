-- Write your query below
select product_name, p.product_id, o.order_id, o.order_date
from products as p
inner join orders as o on p.product_id = o.product_id
where (o.product_id, o.order_date) in (
    select product_id, Max(order_date) from orders
    group by product_id
)
ORDER BY product_name ASC, product_id ASC, order_id ASC