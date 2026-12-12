-- Write your query below
with ranked_orders AS (
    select  c.name as customer_name, c.customer_id, o.order_id, o.order_date,
    ROW_NUMBER() OVER (
        PARTITION BY c.customer_id 
        ORDER BY o.order_date DESC
    ) AS order_rank
    from customers as c
    inner join orders as o on c.customer_id = o.customer_id
)


select customer_name, rc.customer_id, rc.order_id, rc.order_date
from ranked_orders as rc
where rc.order_rank <= 3
order by customer_name ASC, rc.customer_id ASC, rc.order_date DESC
