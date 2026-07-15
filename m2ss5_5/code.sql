create table scores (
    student_id int not null,
    subject varchar(100) not null,
    score decimal(4, 2) not null,
    primary key (student_id, subject)
);

select student_id, avg(score) as average_score 
from scores 
group by student_id;

select student_id, avg(score) as average_score 
from scores 
group by student_id 
having avg(score) >= 7.0;

select student_id, avg(score) as average_score 
from scores 
group by student_id 
having avg(score) = (
    select max(avg_score) 
    from (
        select avg(score) as avg_score 
        from scores 
        group by student_id
    ) as temp
);

select student_id, avg(score) as average_score 
from scores 
group by student_id 
having avg(score) > (
    select avg(score) 
    from scores
);
