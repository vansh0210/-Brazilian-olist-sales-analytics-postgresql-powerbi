--1. Orders table
     CREATE INDEX idx_orders_customer_id
     ON olist_orders_dataset(customer_id);

     CREATE INDEX idx_orders_purchase_timestamp
     ON olist_orders_dataset(order_purchase_timestamp);

     CREATE INDEX idx_orders_order_status
     ON olist_orders_dataset(order_status);

--2. Order Items table
     CREATE INDEX idx_order_items_order_id
     ON olist_order_items_dataset(order_id);

     CREATE INDEX idx_order_items_product_id
     ON olist_order_items_dataset(product_id);

     CREATE INDEX idx_order_items_seller_id
     ON olist_order_items_dataset(seller_id);

--3. Payments table
     CREATE INDEX idx_payments_order_id
     ON olist_order_payments_dataset(order_id);

--4. Customers table
     CREATE INDEX idx_customers_unique_id
     ON olist_customers_dataset(customer_unique_id);

     CREATE INDEX idx_customers_state
     ON olist_customers_dataset(customer_state);

--5. Reviews table
     CREATE INDEX idx_reviews_order_id
     ON olist_order_reviews_dataset(order_id);	 
	 
