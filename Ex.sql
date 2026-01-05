create database Ex01;
use Ex01;

insert into customers (customer_id, full_name, city) values
(1, 'a', 'Hà Nội'),
(2, 'b', 'Hải Phòng'),
(3, 'c', 'Hà Nội'),
(4, 'd', 'Sài Gòn'),
(5, 'e', 'Yên Bái');

insert into orders (order_id, customer_id, order_date, status) values
(101, 1, '2026-01-01', 'completed'),
(102, 1, '2026-01-02', 'pending'),
(103, 2, '2026-01-03', 'completed'),
(104, 3, '2026-01-04', 'cancelled'),
(105, 4, '2025-01-05', 'completed');

select 
    o.order_id,
    c.full_name,
    o.order_date,
    o.status
from orders o
join customers c
on o.customer_id = c.customer_id;

select 
    c.customer_id,
    c.full_name,
    count(o.order_id) as total_orders
from customers c
left join orders o
on c.customer_id = o.customer_id
group by c.customer_id, c.full_name;

select 
    c.customer_id,
    c.full_name,
    count(o.order_id) as total_orders
from customers c
join orders o
on c.customer_id = o.customer_id
group by c.customer_id, c.full_name
having count(o.order_id) >= 1;

-- b2

alter table orders
add column total_amount decimal(10,2);

update orders set total_amount = 1500000 where order_id = 101;
update orders set total_amount = 800000 where order_id = 102;
update orders set total_amount = 2200000 where order_id = 103;
update orders set total_amount = 500000 where order_id = 104;
update orders set total_amount = 3200000 where order_id = 105;

select
    c.customer_id,
    c.full_name,
    sum(o.total_amount) as total_spent
from customers c
join orders o
on c.customer_id = o.customer_id
group by c.customer_id, c.full_name;

select
    c.customer_id,
    c.full_name,
    max(o.total_amount) as max_order_value
from customers c
join orders o
on c.customer_id = o.customer_id
group by c.customer_id, c.full_name;

select
    c.customer_id,
    c.full_name,
    sum(o.total_amount) as total_spent
from customers c
join orders o
on c.customer_id = o.customer_id
group by c.customer_id, c.full_name
order by total_spent desc;

-- b3

select
    order_date,
    sum(total_amount) as total_revenue
from orders
where status = 'completed'
group by order_date;

select
    order_date,
    count(order_id) as total_orders
from orders
where status = 'completed'
group by order_date;

select
    order_date,
    sum(total_amount) as total_revenue
from orders
where status = 'completed'
group by order_date
having sum(total_amount) > 10000000;

-- b4 

create table products (
    product_id int primary key,
    product_name varchar(255) not null,
    price decimal(10,2) not null
);

create table order_items (
    order_id int,
    product_id int,
    quantity int not null,
    primary key (order_id, product_id),
    foreign key (order_id) references orders(order_id),
    foreign key (product_id) references products(product_id)
);

insert into products (product_id, product_name, price) values
(1, 'a', 200000),
(2, 'b', 150000),
(3, 'c', 80000),
(4, 'd', 70000),
(5, 'e', 60000);

insert into order_items (order_id, product_id, quantity) values
(101, 1, 1),
(101, 3, 2),
(102, 2, 1),
(103, 1, 1),
(103, 2, 2),
(104, 4, 1),
(105, 1, 2),
(105, 5, 3);

select
    p.product_id,
    p.product_name,
    sum(oi.quantity) as total_sold
from products p
join order_items oi
on p.product_id = oi.product_id
group by p.product_id, p.product_name;

select
    p.product_id,
    p.product_name,
    sum(oi.quantity * p.price) as revenue
from products p
join order_items oi
on p.product_id = oi.product_id
group by p.product_id, p.product_name;

select
    p.product_id,
    p.product_name,
    sum(oi.quantity * p.price) as revenue
from products p
join order_items oi
on p.product_id = oi.product_id
group by p.product_id, p.product_name
having sum(oi.quantity * p.price) > 5000000;



