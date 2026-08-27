
--Q1How many customers are there?
SELECT COUNT(*) AS total_customers
FROM olist_customers_dataset;

--Q2 How many orders are there for each order status?
SELECT
    order_status,
    COUNT(*) AS total_orders
FROM olist_orders_dataset
GROUP BY order_status
ORDER BY total_orders DESC;

--Q3 What is the average product price?
SELECT
    ROUND(AVG(price), 2) AS average_price
FROM olist_order_items_dataset;

--Q4What are the top 10 product categories by revenue?
SELECT
    p.product_category_name,
    SUM(oi.price) AS revenue
FROM olist_order_items_dataset oi
JOIN olist_products_dataset p
    ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY revenue DESC
LIMIT 10;

--Q5 Which 10 products generated the highest revenue?
SELECT
    product_id,
    SUM(price) AS revenue
FROM olist_order_items_dataset
GROUP BY product_id
ORDER BY revenue DESC
LIMIT 10;

--Q6 What is the most popular payment method?
SELECT
    payment_type,
    COUNT(*) AS transactions
FROM olist_order_payments_dataset
GROUP BY payment_type
ORDER BY transactions DESC;