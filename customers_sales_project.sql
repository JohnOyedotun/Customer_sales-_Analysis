SELECT * FROM sales_data.`customers (1)`;
select
c.customer_id,c.city,c.gender,c.age,c.loyalty_member,
o.customer_id,o.order_id,o.product_id,o.order_date, o.quantity,o.payment_method,
p.product_id,p.product_name,p.category,p.price
from `orders (1)` as o
left join `customers (1)` as c
on o.customer_id = c.customer_id
left join `products (1)` as p
on o.product_id = p.product_id;
select
c.city,c.gender,
o.order_date,o.quantity,
p.product_name,p.category, p.price,
o.quantity * p.price as total_revenue
from `orders (1)` as o
left join `customers (1)` as c
on o.customer_id = c.customer_id
left join `products (1)` as p
on o.product_id = p.product_id;

select
sum(o.quantity * p.price) as total_revenue
from `orders (1)` as o
left join `products (1)` as p 
on o.product_id = p.product_id;

select
p.category,
sum(o.quantity * p.price) as total_revenue
from `orders (1)` as o
left join `products (1)` as p
on o.product_id = p.product_id 
group by p.category
order by total_revenue desc;
select
c.city,
sum(o.quantity * p.price) as total_revenue
from `orders (1)` as o 
left join `customers (1)` as c
on o.customer_id = c.customer_id
left join `products (1)` as p
on o.product_id = p.product_id
group by city
order by total_revenue asc;

select
payment_method,
count(order_id) as total_order
from `orders (1)` 
group by payment_method
order by total_order desc;

select
c.customer_id,c.city,c.gender,c.age
from `customers (1)` as c
left join `orders (1)` as o
on c.customer_id = o.customer_id
where o.order_id is null;

select
p.product_name,
sum(o.quantity * p.price) as total_revenue
from `products (1)` as p
left join `orders (1)` as o
on p.product_id = o.product_id
group by p.product_name
order by total_revenue desc
limit 5;

select
avg(quantity) as average_quantity
from `orders (1)`;

select
date_format (o.order_date, '%y-%m') as sales_month,
count(o.order_id) as total_orders,
sum(o.quantity * p.price) as total_revenue
from `orders (1)` as o
left join `products (1)` as p
on o.product_id = p.product_id
group by date_format(o.order_date, '%y-%m') 
order by sales_month asc;