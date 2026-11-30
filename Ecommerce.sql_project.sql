create database ecommerce_sql;
use ecommerce_sql;

select * from customers;
select * from orders;
select * from order_items;
select * from payments;
select * from products;

-- Q1> What is the total revenue generated?
select sum(order_total) as total_revenue
from orders;
-- Q2> How many orders have been placed?
select count(order_id) as Placed_order
from orders ;
-- Q3> Find the top 5 Best-Selling Products
select p.product_name, sum(o.quantity) As total_quantity_sold 
from order_items o inner join products p
on o.product_id = p.product_id
group by p.product_name
order by total_quantity_sold desc
limit 5;
-- Q4> Which Product category generates the highest revenue
select p.category, round(sum(o.line_total),2) as highest_sell
from order_items o inner join products p 
on o.product_id = p.product_id
group by p.category
order by highest_sell desc
limit 1;
-- Q5> Find the top 10 Highest_spending Customers;
select c.customer_id, c.customer_name, c.city,round(sum(o.order_total),2) as Total
from customers c inner join orders o
on c.customer_id=o.customer_id
where o.order_status='Delivered'
group by c.customer_name,c.customer_id,c.city
order by Total desc
limit 10;
-- Q6> What is the monthly sales trend
select date_format(order_date, '%y-%m') as sales_month, count(order_id) as total_orders,round(sum(order_total),2) as monthly_revenue
from orders where order_status='Delivered'
group by sales_month
order by sales_month;
-- Q7> Which city generates the highest sales
select 
c.city,
count(o.order_id) as Total_orders,
round(sum(o.order_total),2) as Total_sales
from customers c inner join orders o 
on c.customer_id = o.customer_id
where o.order_status = 'Delivered'
group by c.city
order BY Total_sales desc;
-- Q8> Which payment method is most popular
select payment_method, count(payment_id) as Total_transaction , round(sum(amount),2) as total_amount
from payments
where payment_status= 'Paid'
group by payment_method
order by Total_transaction desc;
-- Q9> How many orders are Delivered, Cancelled, Returned, etc.
select
case when order_status='Delivered' then 'Successful'
 when order_status = 'cancelled' then 'Cancelled'
when order_status= 'Returned' then 'Returned'
when order_status='Shipped' then 'In Transit'
when order_status= 'Processing' then 'Processing'
else 'Others'
end as Status_Category, count(order_id) as total_orders
from orders
group by Status_Category
order by total_orders desc;
-- Q10> Which products have never been purchased
select p.product_id, p.product_name,p.category,p.unit_price 
from products p left join order_items o 
on p.product_id=o.product_id
where o.product_id is null;

