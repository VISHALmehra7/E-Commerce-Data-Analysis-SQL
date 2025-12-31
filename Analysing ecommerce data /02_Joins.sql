-- 1.Display each customer’s name along with the orders they have placed.

SELECT name,order_id FROM customers LEFT JOIN orders on customers.customer_id = orders.customer_id where order_id is not null;

-- 2.Show every product along with the category it belongs to

SELECT productname,category_name FROM products LEFT JOIN categories on products.category_id  = categories.category_id;

-- 3.List inventory items along with the supplier responsible for providing them.

CREATE VIEW new_table as SELECT inventory_id ,supplier_name,product_id FROM inventory LEFT JOIN suppliers on inventory.supplier_id=suppliers.supplier_id;

SELECT productname,supplier_name FROM new_table LEFT JOIN products on new_table.product_id = products.product_id;

-- 4.For each order, display the product name and quantity purchased.

CREATE VIEW product_name_quantity_per_order_table as SELECT  product_id, quantity FROM orders LEFT JOIN order_items on  orders.order_id = order_items.order_id where product_id is not null and quantity is not null;

SELECT productname ,quantity FROM product_name_quantity_per_order_table LEFT JOIN products on product_name_quantity_per_order_table.product_id = products.product_id;

-- 5.Identify orders that do not have a corresponding customer record

SELECT order_id ,orders.customer_id FROM orders LEFT JOIN customers on orders.customer_id = customers.customer_id where customers.customer_id is null;

-- 6.Show all products, including those that have never been ordered.

SELECT productname,order_id FROM products LEFT JOIN order_items on products.product_id = order_items.product_id;