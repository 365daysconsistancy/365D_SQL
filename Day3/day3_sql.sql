-- Part 2: Filtering Groups, Math & Logic
-- 1. High-Value Cities (GROUP BY + HAVING):
-- Find all customer cities that have placed more than 1 'completed' order.



-- 2. Order Line Totals (Arithmetic):
-- Using the order_items table, calculate the final discounted price for each line item using the formula:
-- quantity * unit_price_at_sale * (1 - discount_pct / 100.0)
-- Display order_id, product_id, quantity, discount_pct, and the rounded line_total.




-- 3. Price Tier Bucketing (CASE WHEN):
-- Categorize every product in the products table into a new column called price_tier:
-- 'Budget' if unit_price < 3000
-- 'Mid-Range' if unit_price is between 3000 and 15000
-- 'Premium' if unit_price > 15000




-- 4. Above-Average Products (Subquery):
-- Find all products whose unit_price is strictly greater than the average unit_price of all products in the catalog.



-- 5. Monthly Order Summary (DATE_TRUNC / TO_CHAR):
-- Group all orders by month (e.g., 2026-01, 2026-02) and display how many total orders were placed each month, along with the count of 'completed' orders using COUNT(*) FILTER (WHERE status = 'completed').




