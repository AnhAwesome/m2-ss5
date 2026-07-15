create table customers (
    customer_id int auto_increment,
    customer_name varchar(100) not null,
    primary key (customer_id)
);

create table orders (
    order_id int auto_increment,
    order_date datetime default current_timestamp,
    customer_id int not null,
    primary key (order_id),
    foreign key (customer_id) references customers(customer_id)
);

create table order_items (
    order_id int not null,
    product_name varchar(100) not null,
    quantity int not null,
    price decimal(15, 2) not null,
    primary key (order_id, product_name),
    foreign key (order_id) references orders(order_id)
);

select o.order_id, o.order_date, c.customer_name 
from orders o 
join customers c on o.customer_id = c.customer_id;

select o.order_id, oi.product_name, oi.quantity, oi.price 
from orders o 
join order_items oi on o.order_id = oi.order_id;

select o.order_id, sum(oi.quantity * oi.price) as total_amount 
from orders o 
join order_items oi on o.order_id = oi.order_id 
group by o.order_id;

select o.order_id, sum(oi.quantity * oi.price) as total_amount 
from orders o 
join order_items oi on o.order_id = oi.order_id 
group by o.order_id 
having sum(oi.quantity * oi.price) > 10000000;
