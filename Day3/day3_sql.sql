-- Part 2: Filtering Groups, Math & Logic
-- 1. High-Value Cities (GROUP BY + HAVING):
-- Find all customer cities that have placed more than 1 'completed' order.
select * from customers;
select * from orders;

select c.city , count(o.order_id) as completed_orders from 
customers c
inner join orders o
on c.customer_id = o.customer_id
where o.status = 'completed'
group by c.city
having count(o.order_id) >1
order by completed_orders desc;



-- 2. Order Line Totals (Arithmetic):
-- Using the order_items table, calculate the final discounted price for each line item using the formula:
-- quantity * unit_price_at_sale * (1 - discount_pct / 100.0)
-- Display order_id, product_id, quantity, discount_pct, and the rounded line_total.
select * from order_items;
select order_id, product_id, quantity, discount_pct, round((quantity * unit_price_at_sale * ( 1 - discount_pct/100.0))) as total_price
from order_items;


-- 3. Price Tier Bucketing (CASE WHEN):
-- Categorize every product in the products table into a new column called price_tier:
-- 'Budget' if unit_price < 3000
-- 'Mid-Range' if unit_price is between 3000 and 15000
-- 'Premium' if unit_price > 15000
select * from products;

select product_name,
CASE
when unit_price < 3000 THEN 'Budget'
when unit_price between 3000 and 15000 THEN 'Mid Range'
else
'Premium'
end as Price_tier
from products;



-- 4. Above-Average Products (Subquery):
-- Find all products whose unit_price is strictly greater than the average unit_price of all products in the catalog.
select * from products;
select product_name , unit_price 
from products
where unit_price >(select avg(unit_price) from products) ;


-- 5. Monthly Order Summary (DATE_TRUNC / TO_CHAR):
-- Group all orders by month (e.g., 2026-01, 2026-02) 
-- and display how many total orders were placed each month, along with the count of 'completed' orders 
-- using COUNT(*) FILTER (WHERE status = 'completed').
select * from orders;
select TO_CHAR(DATE_TRUNC('month',order_date), 'YYYY-MM') AS order_month,
	count(*) as total_orders,
	count(*) filter(where status = 'completed') as completed_order
from orders 
group by DATE_TRUNC('month',order_date)
order by DATE_TRUNC('month',order_date);




