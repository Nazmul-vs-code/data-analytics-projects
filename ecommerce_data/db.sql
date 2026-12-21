-- Checking Data Types

select table_name, column_name, data_type 
from information_schema.columns 
where table_schema='public';

-- Checking number of records in each table
SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM olist_customers_dataset
UNION ALL
SELECT 'geolocation', COUNT(*) FROM olist_geolocation_dataset
UNION ALL
SELECT 'orders', COUNT(*) FROM olist_orders_dataset
UNION ALL
SELECT 'order_items', COUNT(*) FROM olist_order_items_dataset
UNION ALL
SELECT 'order_payments', COUNT(*) FROM olist_order_payments_dataset
UNION ALL
SELECT 'order_reviews', COUNT(*) FROM olist_order_reviews_dataset
UNION ALL
SELECT 'products', COUNT(*) FROM olist_products_dataset
UNION ALL
SELECT 'sellers', COUNT(*) FROM olist_sellers_dataset
UNION ALL
SELECT 'product_category_name_translation', COUNT(*) FROM product_category_name_translation
ORDER BY table_name;


-- Uiniqueness checking
select * from olist_customers_dataset; 

select count(distinct(customer_unique_id)) from olist_customers_dataset; 

-- Checking missing values

select count(*) as total_rows, 
count(*) filter (where order_id is null) as missing_orderId from olist_orders_dataset;

