-- Write your query below
select d.name as department, e.name as employee, e.salary
from employee as e 
inner join department as d on e.department_id  = d.id
where e.salary = (
    select Max(e2.salary)
    from employee as e2
    WHERE e2.department_id = e.department_id
)
