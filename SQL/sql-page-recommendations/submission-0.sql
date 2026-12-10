-- Write your query below
WITH friends as (
    (select user2_id from friendship where user1_id = 1)
    UNION
    (select user1_id from friendship where user2_id = 1)
)


select DISTINCT(l.page_id) as recommended_page    
from likes as l
inner join friends as f on f.user2_id = l.user_id
where page_id not in ( 
    select page_id from likes 
    where user_id = 1
)

