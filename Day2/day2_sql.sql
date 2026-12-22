-- Day 2
-- Part 1: Joins (Connecting Tables)
-- 1. Customer Orders (INNER JOIN):
-- Show every order's order_id, order_date, status, and the customer's full_name and city. Sort by newest order first.
select * from customers;
select * from orders;

select o.order_id , o.order_date , o.status , c.full_name, c.city 
from orders o
inner join 
customers c
on o.customer_id = c.customer_id
order by o.order_date desc;

-- 2. Inactive Customers (LEFT JOIN + IS NULL):
-- List all customers along with the total number of orders they have placed. 
-- Make sure Kabir Das (who has 0 orders) still appears in your result with a count of 0.
select * from customers;
select * from orders;

select c.customer_id , c.full_name , count(o.order_id) as total_orders
from customers c
left join
orders o
on c.customer_id = o.customer_id
group by c.customer_id , c.full_name
order by total_orders desc , c.full_name;

-- 3. Products & Categories (INNER JOIN):
-- Display each product_name, its category_name, and unit_price. 
-- Sort by category_name alphabetically, then by unit_price from highest to lowest.
select * from products;
select * from categories;

select p.product_name , c.category_name , p.unit_price
from products p
inner join 
categories c
on p.category_id = c.category_id
order by c.category_name asc, p.unit_price desc;



-- 4. Sales Rep Assignment (LEFT JOIN):
-- Show all order_ids and their status, 
-- along with the assigned sales rep's full name (first_name || ' ' || last_name). 
-- If sales_rep_id is NULL, display 'Direct Web Order'.
select * from orders;
select * from employees;

select o.order_id , o.status , COALESCE(e.first_name || ' ' || e.last_name, 'Direct Web Order') as full_rep_name
from orders o
left join 
employees e
on o.sales_rep_id = e.emp_id;




-- 5. Employee Hierarchy (SELF JOIN):
-- Display every employee's name alongside their manager's name. 
-- Show 'No Manager (Top Exec)' for anyone whose manager_id is NULL.
select * from employees;

select e.first_name || ' ' || e.last_name as Employee_Name,  COALESCE(m.first_name || ' ' || m.last_name, 'No Manager - Top Exec') as Manager_Name
from employees e
left join
employees m
on e.manager_id = m.emp_id;


-- Part 2: Filtering Groups, Math & Logic
-- 6. High-Value Cities (GROUP BY + HAVING):
-- Find all customer cities that have placed more than 1 'completed' order.



-- 7. Order Line Totals (Arithmetic):
-- Using the order_items table, calculate the final discounted price for each line item using the formula:
-- quantity * unit_price_at_sale * (1 - discount_pct / 100.0)
-- Display order_id, product_id, quantity, discount_pct, and the rounded line_total.




-- 8. Price Tier Bucketing (CASE WHEN):
-- Categorize every product in the products table into a new column called price_tier:
-- 'Budget' if unit_price < 3000
-- 'Mid-Range' if unit_price is between 3000 and 15000
-- 'Premium' if unit_price > 15000




-- 9. Above-Average Products (Subquery):
-- Find all products whose unit_price is strictly greater than the average unit_price of all products in the catalog.



-- 10. Monthly Order Summary (DATE_TRUNC / TO_CHAR):
-- Group all orders by month (e.g., 2026-01, 2026-02) and display how many total orders were placed each month, along with the count of 'completed' orders using COUNT(*) FILTER (WHERE status = 'completed').



