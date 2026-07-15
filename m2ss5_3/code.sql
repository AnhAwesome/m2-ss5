create table products (
    product_id int auto_increment,
    product_name varchar(100) not null,
    category varchar(50) not null,
    price decimal(15, 2) not null,
    primary key (product_id)
);

select * from products 
where price > (select avg(price) from products);

select * from products p
where price = (select max(price) from products where category = p.category);

select * from products 
where category in (select category from products where price > 20000000);
