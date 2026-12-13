-- Week 03 · SQL I: your first 25 queries.
-- Open data/cafe.db in any SQLite tool. Run each query. Read the answer out loud.
-- Tables: sales (one row per order line), menu (item, category, price), branches.

-- 1. Look before you think: the first 10 orders.
SELECT * FROM sales LIMIT 10;

-- 2. How many order lines in total?
SELECT COUNT(*) AS order_lines FROM sales;

-- 3. Total revenue in birr. (qty × unit price, added up)
SELECT SUM(qty * unit_price_birr) AS revenue_birr FROM sales;

-- 4. Revenue per branch, biggest first.
SELECT branch, SUM(qty * unit_price_birr) AS revenue_birr
FROM sales
GROUP BY branch
ORDER BY revenue_birr DESC;

-- 5. YOUR TURN: the 5 best-selling items by quantity.
-- Hint: GROUP BY item, SUM(qty), ORDER BY ... DESC, LIMIT 5.


-- 6. YOUR TURN: how many orders were paid with mobile money?
-- Hint: WHERE payment = '...'


-- 7. YOUR TURN: which waiter brought in the most revenue?


-- 8. YOUR TURN: revenue per day of the week. Is Saturday really the busiest?
-- Hint: strftime('%w', date) gives 0 = Sunday ... 6 = Saturday.


-- 9–25. YOUR TURN: write 17 more. Ask one real question for each:
-- a waiter, an owner or a customer would ask it. Write the question as a comment first.
