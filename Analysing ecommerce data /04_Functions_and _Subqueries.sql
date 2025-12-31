-- 1.Calculate the profit earned from each product by comparing selling price and cost

SELECT productname,price,cost,(price-cost)as profit_or_loss FROM products;

-- 2.Determine the highest, lowest, and average order value in the system.

SELECT MAX(total_price_per_order)as max_order_value,MIN(total_price_per_order)as min_order_value,AVG(total_price_per_order) as avg_order_value FROM order_id_total_revenue; 

-- 3.Calculate how much total revenue each customer has generated over time.

SELECT customer_id ,SUM(total_price_per_order) as total_revenue_per_customer FROM orders LEFT JOIN order_id_total_revenue on orders.order_id = order_id_total_revenue.order_id GROUP BY customer_id;

-- 4.Find products that are priced higher than the average product price.

SELECT productname,price FROM products WHERE price > (SELECT AVG(price ) from products)  ;

-- 5.Identify customers who have never placed any order.

SELECT name,order_id FROM customers LEFT JOIN orders on customers.customer_id = orders.customer_id where order_id is null;

-- 6.Find products that were ordered but never returned.

SELECT DISTINCT product_id FROM order_items WHERE order_item_id NOT IN (SELECT order_item_id FROM returns);


