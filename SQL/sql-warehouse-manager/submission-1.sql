-- Write your query below
select w.name as warehouse_name, 
SUM((p.width * p.length * p.height) * w.units) as volume
from products as p

inner join warehouse as w on w.product_id = p.product_id
group by w.name
order by w.name
