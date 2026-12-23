-- DAY 1 : Date -> 2026-12-21
-- 1. Select all data from customer table
select * from customers;

-- 2. Select Specific Columns with Aliases (AS)
select full_name as Name from customers;

-- 3. Filter Rows (WHERE)
select * from customers where country = 'India';

-- 4. Combine Multiple Conditions (AND, OR, NOT)
select * from customers where country = 'India' and city = 'Delhi';
select * from customers where country = 'India' OR country = 'UK';
select * from customers where country != 'India';

-- 5. Sort Results (ORDER BY)
select * from customers order by full_name desc;
select * from customers order by full_name ASC;

-- 6. Limit the Number of Rows (LIMIT)
select * from customers order by signup_date asc limit 3;

-- 7. Get Unique Values (DISTINCT)

select DISTINCT country from customers ;

-- 8. Handle Missing Data (IS NULL and COALESCE)
select full_name , COALESCE(phone, 'Not Provided') 
from customers
where phone IS NULL;

-- 9. Search Patterns (ILIKE)
select * from customers where full_name like 'A%';


-- 10. Summarize Data (COUNT, AVG, GROUP BY)
select * from products;
select category_id, count(*) as product_qty , round(avg(unit_price),2) as avg_price
from products
group by category_id
order by category_id;


-- DAY 2 : Date -> 2026-12-22
-- Joins (Connecting Tables)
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


-- DAY 3 : Date -> 2026-12-23
