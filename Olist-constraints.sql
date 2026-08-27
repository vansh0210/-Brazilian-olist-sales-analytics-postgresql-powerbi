ALTER TABLE olist_order_reviews_dataset
DROP CONSTRAINT olist_order_reviews_dataset_pkey;

--checking check what constraints currently exist on your reviews table
SELECT
    constraint_name,
    constraint_type
FROM information_schema.table_constraints
WHERE table_name = 'olist_order_reviews_dataset';