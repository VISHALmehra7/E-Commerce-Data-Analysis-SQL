-- 1.Customers from specific city 

SELECT * FROM customers where city ="Budapest";

-- 2.Identify all products whose selling price is greater than ₹1000

SELECT productname, price FROM products where price >1000;

-- 3.Find all orders that were placed within the last 30 days.

SELECT order_id ,order_date from  orders where order_date between '2025-11-29' and '2025-12-28';

-- 4.List all products that are currently unavailable due to zero inventory.

SELECT product_id , stock_level FROM inventory where stock_level =0;

-- 5.Display the most recently registered customers in the system

SELECT name,email,city FROM customers where created_at between '2025-12-20' and '2025-12-25';

-- 6.Show only the first 10 products from the product catalog

SELECT productname,price FROM products LIMIT 10 OFFSET 10;
