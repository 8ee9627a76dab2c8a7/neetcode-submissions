-- Write your query below
select max(num) as num
from (
    SELECT num
    FROM my_numbers
    GROUP BY num
    HAVING COUNT(*) = 1
) as single_vals
