create table students (
    student_id int auto_increment,
    full_name varchar(100) not null,
    birth_year int not null,
    gender varchar(10) not null,
    score decimal(4, 2) not null,
    primary key (student_id)
);

select student_id, upper(full_name) from students;

select full_name, (year(curdate()) - birth_year) as age from students;

select round(score, 1) from students;

select count(student_id), max(score), min(score) from students;
