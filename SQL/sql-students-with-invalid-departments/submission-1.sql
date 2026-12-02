-- Write your query below
select s.id, s.name
from students as s 
left join departments as d on d.id = s.department_id
where d.id is null

