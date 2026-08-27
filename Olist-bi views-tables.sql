--product view
CREATE OR REPLACE VIEW bi_product AS
SELECT
    p.product_id,
    p.product_category_name,
    p.product_weight_g,
    p.product_length_cm,
    p.product_height_cm,
    p.product_width_cm
FROM olist_products_dataset p;

--orders view
CREATE OR REPLACE VIEW bi_orders AS
SELECT
    o.order_id,
    o.customer_id,
    o.order_status,
    o.order_purchase_timestamp,
    o.order_delivered_customer_date,
    o.order_estimated_delivery_date
FROM olist_orders_dataset o;

--sales view
CREATE OR REPLACE VIEW bi_sales AS
SELECT
    oi.order_id,
    oi.order_item_id,
    oi.product_id,
    oi.seller_id,
    oi.shipping_limit_date::date AS shipping_limit_date,
    oi.price,
    oi.freight_value,

    c.customer_id,
    c.customer_unique_id,
    c.customer_city,
    c.customer_state,

    o.order_status,
    o.order_purchase_timestamp::date AS purchase_date,
    o.order_delivered_customer_date::date AS delivered_date,
    o.order_estimated_delivery_date::date AS estimated_date,

    (
        o.order_delivered_customer_date::date
        - o.order_purchase_timestamp::date
    ) AS delivery_days,

    CASE
        WHEN o.order_status = 'delivered'
        AND o.order_delivered_customer_date IS NOT NULL
        AND o.order_estimated_delivery_date IS NOT NULL
        AND o.order_delivered_customer_date::date
            > o.order_estimated_delivery_date::date
        THEN 1
        ELSE 0
    END AS is_late,

    p.product_category_name AS category,

    r.review_score,

    pay.payment_type,
    pay.payment_installments,
    pay.payment_value,

    s.seller_city,
    s.seller_state

FROM olist_order_items_dataset AS oi

JOIN olist_orders_dataset AS o
    ON oi.order_id = o.order_id

LEFT JOIN olist_customers_dataset AS c
    ON o.customer_id = c.customer_id

LEFT JOIN olist_products_dataset AS p
    ON oi.product_id = p.product_id

LEFT JOIN olist_order_reviews_dataset AS r
    ON oi.order_id = r.order_id

LEFT JOIN olist_order_payments_dataset AS pay
    ON oi.order_id = pay.order_id

LEFT JOIN olist_sellers_dataset AS s
    ON oi.seller_id = s.seller_id;
	
--customers view
CREATE OR REPLACE VIEW bi_customers AS
SELECT
    c.customer_id,
    c.customer_unique_id,
    c.customer_city,
    c.customer_state
FROM olist_customers_dataset c;	

--payment view
CREATE OR REPLACE VIEW bi_payments AS
SELECT
    order_id,
    payment_type,
    payment_installments,
    payment_value
FROM olist_order_payments_dataset;

--reviews views
CREATE OR REPLACE VIEW bi_reviews AS
SELECT
    review_id,
    order_id,
    review_score,
    review_creation_date,
    review_answer_timestamp
FROM olist_order_reviews_dataset;

