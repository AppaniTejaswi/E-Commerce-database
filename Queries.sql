- 1. View all customers
SELECT * FROM customers;

-- 2. View all products
SELECT * FROM products;

-- 3. View all orders
SELECT * FROM orders;

-- 4. Total revenue
SELECT SUM(amount) AS Total_Revenue
FROM payments;

-- 5. Average payment
SELECT AVG(amount) AS Average_Payment
FROM payments;

-- 6. Highest payment
SELECT MAX(amount) AS Highest_Payment
FROM payments;

-- 7. Lowest payment
SELECT MIN(amount) AS Lowest_Payment
FROM payments;

-- 8. Number of customers
SELECT COUNT(*) AS Total_Customers
FROM customers;

-- 9. Products with stock less than 30
SELECT *
FROM products
WHERE stock < 30;

-- 10. Products costing above 1000
SELECT *
FROM products
WHERE price > 1000;

-- 11. Customers from Hyderabad
SELECT *
FROM customers
WHERE city='Hyderabad';

-- 12. Customers registered after Feb 1
SELECT *
FROM customers
WHERE registration_date>'2024-02-01';

-- 13. Orders by status
SELECT order_status,COUNT(*) Total
FROM orders
GROUP BY order_status;

-- 14. Revenue by payment method
SELECT payment_method,
SUM(amount) Revenue
FROM payments
GROUP BY payment_method;

-- 15. Total sales by product
SELECT
p.product_name,
SUM(oi.quantity) Quantity_Sold
FROM order_items oi
JOIN products p
ON oi.product_id=p.product_id
GROUP BY p.product_name;

-- 16. Revenue by category
SELECT
c.category_name,
SUM(oi.quantity*oi.unit_price) Revenue
FROM order_items oi
JOIN products p
ON oi.product_id=p.product_id
JOIN categories c
ON p.category_id=c.category_id
GROUP BY c.category_name;

-- 17. Top spending customers
SELECT
c.first_name,
c.last_name,
SUM(pay.amount) Total_Spent
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id
JOIN payments pay
ON o.order_id=pay.order_id
GROUP BY c.customer_id
ORDER BY Total_Spent DESC;

-- 18. Number of orders per customer
SELECT
customer_id,
COUNT(*) Orders
FROM orders
GROUP BY customer_id;

-- 19. Products sorted by price
SELECT *
FROM products
ORDER BY price DESC;

-- 20. Customers sorted alphabetically
SELECT *
FROM customers
ORDER BY first_name;

-- 21. Top 3 expensive products
SELECT *
FROM products
ORDER BY price DESC
LIMIT 3;

-- 22. Total stock value
SELECT
SUM(price*stock) Inventory_Value
FROM products;

-- 23. Products never ordered
SELECT p.product_name
FROM products p
LEFT JOIN order_items oi
ON p.product_id=oi.product_id
WHERE oi.product_id IS NULL;

-- 24. Customers without orders
SELECT c.first_name,c.last_name
FROM customers c
LEFT JOIN orders o
ON c.customer_id=o.customer_id
WHERE o.customer_id IS NULL;

-- 25. Monthly revenue
SELECT
MONTH(payment_date) Month,
SUM(amount) Revenue
FROM payments
GROUP BY MONTH(payment_date);

-- 26. Average product price by category
SELECT
c.category_name,
AVG(price) Avg_Price
FROM products p
JOIN categories c
ON p.category_id=c.category_id
GROUP BY c.category_name;

-- 27. Employee salary details
SELECT *
FROM employees
ORDER BY salary DESC;

-- 28. Highest paid employee
SELECT *
FROM employees
ORDER BY salary DESC
LIMIT 1;

-- 29. Average delivery days
SELECT
AVG(delivery_days) Average_Delivery
FROM shippers;

-- 30. Complete order report
SELECT
o.order_id,
c.first_name,
p.product_name,
oi.quantity,
pay.amount,
pay.payment_method
FROM orders o
JOIN customers c
ON o.customer_id=c.customer_id
JOIN order_items oi
ON o.order_id=oi.order_id
JOIN products p
ON oi.product_id=p.product_id
JOIN payments pay
ON o.order_id=pay.order_id;
-- 31. Running Total Revenue
SELECT
payment_date,
amount,
SUM(amount) OVER(ORDER BY payment_date) AS Running_Total
FROM payments;

-- 32. Rank Customers by Spending
SELECT
c.first_name,
SUM(p.amount) AS Total_Spent,
RANK() OVER(ORDER BY SUM(p.amount) DESC) AS Customer_Rank
FROM customers c
JOIN orders o ON c.customer_id=o.customer_id
JOIN payments p ON o.order_id=p.order_id
GROUP BY c.customer_id;

-- 33. Top 3 Highest Revenue Orders
SELECT *
FROM payments
ORDER BY amount DESC
LIMIT 3;

-- 34. Create View
CREATE VIEW customer_orders AS
SELECT
c.first_name,
o.order_id,
o.order_status
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id;

SELECT * FROM customer_orders;

-- 35. Revenue by State
SELECT
c.state,
SUM(p.amount) Revenue
FROM customers c
JOIN orders o ON c.customer_id=o.customer_id
JOIN payments p ON o.order_id=p.order_id
GROUP BY c.state;

-- 36. Most Expensive Product
SELECT *
FROM products
ORDER BY price DESC
LIMIT 1;

-- 37. Cheapest Product
SELECT *
FROM products
ORDER BY price
LIMIT 1;

-- 38. Total Products in Each Category
SELECT
c.category_name,
COUNT(*) Products
FROM products p
JOIN categories c
ON p.category_id=c.category_id
GROUP BY c.category_name;

-- 39. Employees earning above average salary
SELECT *
FROM employees
WHERE salary >
(SELECT AVG(salary) FROM employees);

-- 40. Customers with Delivered Orders
SELECT
c.first_name,
o.order_status
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id
WHERE o.order_status='Delivered';
