create table employees (
    emp_id int auto_increment,
    full_name varchar(100) not null,
    department varchar(50) not null,
    salary decimal(15, 2) not null,
    primary key (emp_id)
);

select department, count(emp_id) from employees group by department;

select department, avg(salary) from employees group by department;

select department, count(emp_id) from employees group by department having count(emp_id) > 3;

select department, avg(salary) from employees group by department having avg(salary) > 12000000;
