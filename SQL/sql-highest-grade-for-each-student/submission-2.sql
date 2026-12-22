With max_score as (
    select student_id, exam_id, score,
    row_number() over (partition by student_id order by score desc, exam_id asc) as rowed
    from exam_results
)

select student_id, exam_id, score from max_score
where rowed = 1
order by student_id;