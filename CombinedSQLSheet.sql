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