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

select o.order_id, c.customer_name, sum(oi.quantity * oi.price) as total_amount 
from orders o 
join customers c on o.customer_id = c.customer_id 
join order_items oi on o.order_id = oi.order_id 
group by o.order_id, c.customer_name;

select c.customer_id, c.customer_name, sum(oi.quantity * oi.price) as total_revenue 
from customers c 
join orders o on c.customer_id = o.customer_id 
join order_items oi on o.order_id = oi.order_id 
group by c.customer_id, c.customer_name;

select c.customer_id, c.customer_name, sum(oi.quantity * oi.price) as total_revenue 
from customers c 
join orders o on c.customer_id = o.customer_id 
join order_items oi on o.order_id = oi.order_id 
group by c.customer_id, c.customer_name 
having sum(oi.quantity * oi.price) > 20000000;

select c.customer_id, c.customer_name, sum(oi.quantity * oi.price) as total_revenue 
from customers c 
join orders o on c.customer_id = o.customer_id 
join order_items oi on o.order_id = oi.order_id 
group by c.customer_id, c.customer_name 
order by total_revenue desc 
limit 1;
