-- Write your query below
with results as (
    select student_id, exam_id, score,
    ROW_NUMBER() OVER (
            PARTITION BY student_id
            ORDER BY score DESC, exam_id ASC
    ) AS rn
    from exam_results
)


select student_id, exam_id, score
from results
where rn = 1
order by student_id