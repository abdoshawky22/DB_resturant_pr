-- ==========================================
-- Customer Queries
-- ==========================================

-- Display all customers
-- Useful for reviewing the restaurant's customer
SELECT *
FROM customer;

-- Search customers by name
-- Useful for quickly finding a customer when we need 
SELECT *
FROM customer
WHERE full_name ILIKE '%ahmed%';

-- Filter customers by address
-- Useful for finding customers in a particular delivery area.
SELECT *
FROM customer
WHERE address ILIKE '%maadi%';

-- Count registered customers
-- Useful for tracking the size of the restaurant's customer base.
SELECT COUNT(*) AS total_customers
FROM customer;

-- ==========================================
-- Employee Queries
-- ==========================================

-- Display all employees
-- Useful for reviewing the restaurant's staff
SELECT *
FROM employee;

-- Find employees by position
-- Useful for locating staff members assigned to a specific role.
SELECT employee_id, full_name, position, phone
FROM employee
WHERE position = 'waiter';

-- Sort employees by salary from highest to lowest
-- Useful for reviewing staff salaries
SELECT employee_id, full_name, position, salary
FROM employee
ORDER BY salary DESC;

-- Calculate average and highest employee salary
-- Useful for summarizing payroll levels and salary ranges.
SELECT AVG(salary) AS average_salary,
       MAX(salary) AS highest_salary
FROM employee;

-- Count orders handled by each employee
-- Useful for comparing workloads while also including employees with no orders.
SELECT e.employee_id,
       e.full_name,
       COUNT(o.order_id) AS order_count
FROM employee AS e
LEFT JOIN orders AS o
    ON o.employee_id = e.employee_id
GROUP BY e.employee_id, e.full_name
ORDER BY order_count DESC, e.full_name;

-- ==========================================
-- Menu & Category Queries
-- ==========================================

-- Display all menu items
-- Useful for reviewing the restaurant's current menu and prices.
SELECT *
FROM menu_item;

-- Display all menu categories
-- Useful for reviewing how the menu is organized.
SELECT *
FROM category;

-- Filter menu items below a price
-- Useful for finding affordable options for customers or promotions.
SELECT item_id, item_name, price
FROM menu_item
WHERE price < 200
ORDER BY price;

-- Sort menu items from most to least expensive
-- Useful for comparing menu prices.
SELECT item_id, item_name, price
FROM menu_item
ORDER BY price DESC, item_name;

-- Find the most expensive menu item
-- Useful for identifying the highest-priced item on the menu.
SELECT item_id, item_name, price
FROM menu_item
ORDER BY price DESC, item_name
LIMIT 1;

-- Find the cheapest menu item
-- Useful for identifying the lowest-priced item on the menu.
SELECT item_id, item_name, price
FROM menu_item
ORDER BY price, item_name
LIMIT 1;

-- View the full menu with categories
-- Useful for displaying menu items grouped with their category names.
SELECT m.item_id,
       m.item_name,
       m.description,
       m.price,
       c.category_name
FROM menu_item AS m
JOIN category AS c
    ON c.category_id = m.category_id
ORDER BY c.category_name, m.item_name;

-- Count menu items in each category
-- Useful for understanding the size and distribution of menu sections.
SELECT c.category_id,
       c.category_name,
       COUNT(m.item_id) AS item_count
FROM category AS c
LEFT JOIN menu_item AS m
    ON m.category_id = c.category_id
GROUP BY c.category_id, c.category_name
ORDER BY item_count;


-- ==========================================
-- Restaurant Table Queries
-- ==========================================

-- Display all restaurant tables
-- Useful for reviewing table numbers, capacities, and current statuses.
SELECT *
FROM restaurant_table
ORDER BY table_number;

-- Show available tables
-- Useful for finding tables that can be assigned to arriving guests.
SELECT table_id, table_number, capacity
FROM restaurant_table
WHERE status = 'available'
ORDER BY capacity, table_number;

-- Show reserved tables
-- Useful for checking which tables are assigned to upcoming reservations.
SELECT table_id, table_number, capacity
FROM restaurant_table
WHERE status = 'reserved'
ORDER BY table_number;

-- Find available tables that can seat a party
-- Useful for matching available table capacity to a group's size.
SELECT table_id, table_number, capacity
FROM restaurant_table
WHERE status = 'available'
  AND capacity >= 4
ORDER BY capacity, table_number;


-- ==========================================
-- Orders Queries
-- ==========================================

-- Display all orders
-- Useful for reviewing the restaurant's complete order list.
SELECT *
FROM orders
ORDER BY order_date DESC, order_id DESC;

-- Display completed orders
-- Useful for reviewing orders that have been fulfilled.
SELECT *
FROM orders
WHERE order_status = 'completed'
ORDER BY order_date DESC, order_id DESC;

-- Display pending orders
-- Useful for identifying orders that still need attention.
SELECT *
FROM orders
WHERE order_status = 'pending'
ORDER BY order_date, order_id;

-- Find orders within a date range
-- Useful for reviewing activity during a chosen business period, adjust the dates as needed.
SELECT *
FROM orders
WHERE order_date BETWEEN DATE '2026-11-20' AND DATE '2026-12-05'
ORDER BY order_date, order_id;

-- View orders with customer, employee, and table information
-- Useful for giving staff a single view of who placed each order and who handled it.
SELECT o.order_id,
       o.order_date,
       o.order_status,
       c.full_name AS customer_name,
       e.full_name AS employee_name,
       rt.table_number
FROM orders AS o
JOIN customer AS c
    ON c.customer_id = o.customer_id
JOIN employee AS e
    ON e.employee_id = o.employee_id
JOIN restaurant_table AS rt
    ON rt.table_id = o.table_id
ORDER BY o.order_date DESC, o.order_id DESC;


-- ==========================================
-- Order Details Queries
-- ==========================================

-- Display all order detail lines
-- Useful for reviewing the menu items and quantities recorded for every order.
SELECT *
FROM order_details
ORDER BY order_id, order_detail_id;

-- Display the items in one order
-- Useful for checking the contents of a specific order; replace 1 with the desired order ID.
SELECT od.order_id,
       m.item_name,
       od.quantity,
       od.unit_price,
       od.quantity * od.unit_price AS line_total
FROM order_details AS od
JOIN menu_item AS m
    ON m.item_id = od.item_id
WHERE od.order_id = 1
ORDER BY m.item_name;

-- Calculate the total for every order
-- Useful for checking order totals from their item quantities and recorded unit prices.
SELECT order_id,
       SUM(quantity * unit_price) AS calculated_order_total
FROM order_details
GROUP BY order_id
ORDER BY order_id;

-- ==========================================
-- Payment Queries
-- ==========================================

-- Display all payments
-- Useful for reviewing recorded payment methods, dates, and amounts.
SELECT *
FROM payment
ORDER BY payment_date DESC, payment_id DESC;

-- Filter payments by payment method
-- Useful for reviewing transactions made using a particular payment option.
SELECT payment_id, order_id, payment_date, total_amount
FROM payment
WHERE payment_method = 'cash'
ORDER BY payment_date DESC, payment_id DESC;

-- Summarize payments by payment method
-- Useful for comparing transaction counts and collected amounts across payment options.
SELECT payment_method,
       COUNT(*) AS payment_count,
       SUM(total_amount) AS total_amount
FROM payment
GROUP BY payment_method
ORDER BY total_amount DESC, payment_method;


-- ==========================================
-- Reports & Statistics
-- ==========================================

-- Count all orders
-- Useful for measuring the restaurant's overall order volume.
SELECT COUNT(*) AS total_orders
FROM orders;

-- Calculate total recorded revenue
-- Useful for getting the sum of payment amounts recorded in the system.
SELECT COALESCE(SUM(total_amount), 0) AS total_revenue
FROM payment;

-- Calculate daily sales
-- Useful for comparing revenue collected on each payment date.
SELECT payment_date,
       SUM(total_amount) AS daily_sales
FROM payment
GROUP BY payment_date
ORDER BY payment_date;

-- Find the best-selling menu items
-- Useful for identifying popular items to guide purchasing and menu planning.
SELECT m.item_id,
       m.item_name,
       SUM(od.quantity) AS units_sold
FROM order_details AS od
JOIN menu_item AS m
    ON m.item_id = od.item_id
JOIN orders AS o
    ON o.order_id = od.order_id
WHERE o.order_status = 'completed'
GROUP BY m.item_id, m.item_name
ORDER BY units_sold DESC, m.item_name
LIMIT 10;

-- Find the most active customers
-- Useful for identifying frequent customers for service follow-up or loyalty offers.
SELECT c.customer_id,
       c.full_name,
       COUNT(o.order_id) AS order_count
FROM customer AS c
JOIN orders AS o
    ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.full_name
ORDER BY order_count DESC, c.full_name
LIMIT 10;

