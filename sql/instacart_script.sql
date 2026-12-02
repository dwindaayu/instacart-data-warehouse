-- Raw table record counts

SELECT
    COUNT(*) AS total_records
FROM `instacart-data-warehouse.instacart_raw.departments`;

SELECT
    COUNT(*) AS total_records
FROM `instacart-data-warehouse.instacart_raw.aisles`;

SELECT
    COUNT(*) AS total_records
FROM `instacart-data-warehouse.instacart_raw.products`;

SELECT
    COUNT(*) AS total_records
FROM `instacart-data-warehouse.instacart_raw.orders`;

SELECT
    COUNT(*) AS total_records
FROM `instacart-data-warehouse.instacart_raw.order_products__train`;

SELECT
    COUNT(*) AS total_records
FROM `instacart-data-warehouse.instacart_raw.order_products__prior`;

SELECT 'departments' AS table_name, COUNT(*) AS total_records
FROM `instacart-data-warehouse.instacart_raw.departments`

UNION ALL
SELECT 'aisles', COUNT(*)
FROM `instacart-data-warehouse.instacart_raw.aisles`

UNION ALL
SELECT 'products', COUNT(*)
FROM `instacart-data-warehouse.instacart_raw.products`

UNION ALL
SELECT 'orders', COUNT(*)
FROM `instacart-data-warehouse.instacart_raw.orders`

UNION ALL
SELECT 'order_products__train', COUNT(*)
FROM `instacart-data-warehouse.instacart_raw.order_products__train`

UNION ALL
SELECT 'order_products__prior', COUNT(*)
FROM `instacart-data-warehouse.instacart_raw.order_products__prior`;


-- Missing value checks

SELECT
    COUNT(*) AS total_records,
    COUNTIF(order_id IS NULL) AS missing_order_id,
    COUNTIF(user_id IS NULL) AS missing_user_id,
    COUNTIF(eval_set IS NULL) AS missing_eval_set,
    COUNTIF(order_number IS NULL) AS missing_order_number,
    COUNTIF(order_dow IS NULL) AS missing_order_dow,
    COUNTIF(order_hour_of_day IS NULL) AS missing_order_hour,
    COUNTIF(days_since_prior_order IS NULL) AS missing_days_since_prior
FROM `instacart-data-warehouse.instacart_raw.orders`;

SELECT
    COUNT(*) AS total_records,
    COUNTIF(product_id IS NULL) AS missing_product_id,
    COUNTIF(product_name IS NULL) AS missing_product_name,
    COUNTIF(aisle_id IS NULL) AS missing_aisle_id,
    COUNTIF(department_id IS NULL) AS missing_department_id
FROM `instacart-data-warehouse.instacart_raw.products`;

SELECT
    COUNT(*) AS total_records,
    COUNTIF(aisle_id IS NULL) AS missing_aisle_id,
    COUNTIF(aisle IS NULL) AS missing_aisle
FROM `instacart-data-warehouse.instacart_raw.aisles`;

SELECT
    COUNT(*) AS total_records,
    COUNTIF(department_id IS NULL) AS missing_department_id,
    COUNTIF(department IS NULL) AS missing_department
FROM `instacart-data-warehouse.instacart_raw.departments`;

SELECT
    COUNT(*) AS total_records,
    COUNTIF(order_id IS NULL) AS missing_order_id,
    COUNTIF(product_id IS NULL) AS missing_product_id,
    COUNTIF(add_to_cart_order IS NULL) AS missing_cart_order,
    COUNTIF(reordered IS NULL) AS missing_reordered
FROM `instacart-data-warehouse.instacart_raw.order_products__train`;

SELECT
    COUNT(*) AS total_records,
    COUNTIF(order_id IS NULL) AS missing_order_id,
    COUNTIF(product_id IS NULL) AS missing_product_id,
    COUNTIF(add_to_cart_order IS NULL) AS missing_cart_order,
    COUNTIF(reordered IS NULL) AS missing_reordered
FROM `instacart-data-warehouse.instacart_raw.order_products__prior`;

-- Duplicate key checks

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS unique_order_ids,
    COUNT(*) - COUNT(DISTINCT order_id) AS duplicate_order_ids
FROM `instacart-data-warehouse.instacart_raw.orders`;

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT product_id) AS unique_product_ids,
    COUNT(*) - COUNT(DISTINCT product_id) AS duplicate_product_ids
FROM `instacart-data-warehouse.instacart_raw.products`;

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT aisle_id) AS unique_aisle_ids,
    COUNT(*) - COUNT(DISTINCT aisle_id) AS duplicate_aisle_ids
FROM `instacart-data-warehouse.instacart_raw.aisles`;

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT department_id) AS unique_department_ids,
    COUNT(*) - COUNT(DISTINCT department_id) AS duplicate_department_ids
FROM `instacart-data-warehouse.instacart_raw.departments`;

WITH unique_pairs AS (
    SELECT
        order_id,
        product_id
    FROM `instacart-data-warehouse.instacart_raw.order_products__train`
    GROUP BY order_id, product_id
)

SELECT
    (SELECT COUNT(*)
     FROM `instacart-data-warehouse.instacart_raw.order_products__train`) AS total_records,
    COUNT(*) AS unique_order_product_pairs,
    (SELECT COUNT(*)
     FROM `instacart-data-warehouse.instacart_raw.order_products__train`) - COUNT(*) AS duplicate_records
FROM unique_pairs;

WITH unique_pairs AS (
    SELECT
        order_id,
        product_id
    FROM `instacart-data-warehouse.instacart_raw.order_products__prior`
    GROUP BY order_id, product_id
)

SELECT
    (SELECT COUNT(*)
     FROM `instacart-data-warehouse.instacart_raw.order_products__prior`) AS total_records,
    COUNT(*) AS unique_order_product_pairs,
    (SELECT COUNT(*)
     FROM `instacart-data-warehouse.instacart_raw.order_products__prior`) - COUNT(*) AS duplicate_records
FROM unique_pairs;

-- Referential integrity checks

SELECT
    COUNT(*) AS total_products,
    COUNTIF(a.aisle_id IS NULL) AS unmatched_aisle_ids
FROM `instacart-data-warehouse.instacart_raw.products` AS p
LEFT JOIN `instacart-data-warehouse.instacart_raw.aisles` AS a
    ON p.aisle_id = a.aisle_id;
    
SELECT
    COUNT(*) AS total_products,
    COUNTIF(d.department_id IS NULL) AS unmatched_department_ids
FROM `instacart-data-warehouse.instacart_raw.products` AS p
LEFT JOIN `instacart-data-warehouse.instacart_raw.departments` AS d
    ON p.department_id = d.department_id;
    
SELECT
    COUNT(*) AS total_train_records,
    COUNTIF(o.order_id IS NULL) AS unmatched_order_ids
FROM `instacart-data-warehouse.instacart_raw.order_products__train` AS t
LEFT JOIN `instacart-data-warehouse.instacart_raw.orders` AS o
    ON t.order_id = o.order_id;
    
SELECT
    COUNT(*) AS total_prior_records,
    COUNTIF(o.order_id IS NULL) AS unmatched_order_ids
FROM `instacart-data-warehouse.instacart_raw.order_products__prior` AS p
LEFT JOIN `instacart-data-warehouse.instacart_raw.orders` AS o
    ON p.order_id = o.order_id;
    
SELECT
    COUNT(*) AS total_train_records,
    COUNTIF(p.product_id IS NULL) AS unmatched_product_ids
FROM `instacart-data-warehouse.instacart_raw.order_products__train` AS t
LEFT JOIN `instacart-data-warehouse.instacart_raw.products` AS p
    ON t.product_id = p.product_id;
    
SELECT
    COUNT(*) AS total_prior_records,
    COUNTIF(p.product_id IS NULL) AS unmatched_product_ids
FROM `instacart-data-warehouse.instacart_raw.order_products__prior` AS pr
LEFT JOIN `instacart-data-warehouse.instacart_raw.products` AS p
    ON pr.product_id = p.product_id;
    
-- Invalid value checks

SELECT
    COUNT(*) AS total_orders,
    COUNTIF(order_dow NOT BETWEEN 0 AND 6) AS invalid_order_dow,
    COUNTIF(order_hour_of_day NOT BETWEEN 0 AND 23) AS invalid_order_hour,
    COUNTIF(order_number < 1) AS invalid_order_number,
    COUNTIF(days_since_prior_order < 0) AS negative_days_since_prior,
    COUNTIF(days_since_prior_order IS NULL AND order_number > 1)
        AS unexpected_missing_prior_days
FROM `instacart-data-warehouse.instacart_raw.orders`;

SELECT
    COUNT(*) AS total_records,
    COUNTIF(reordered NOT IN (0, 1)) AS invalid_reordered,
    COUNTIF(add_to_cart_order < 1) AS invalid_cart_order,
    COUNTIF(reordered = 0) AS first_time_purchases,
    COUNTIF(reordered = 1) AS repeat_purchases
FROM `instacart-data-warehouse.instacart_raw.order_products__train`;

SELECT
    COUNT(*) AS total_records,
    COUNTIF(reordered NOT IN (0, 1)) AS invalid_reordered,
    COUNTIF(add_to_cart_order < 1) AS invalid_cart_order,
    COUNTIF(reordered = 0) AS first_time_purchases,
    COUNTIF(reordered = 1) AS repeat_purchases
FROM `instacart-data-warehouse.instacart_raw.order_products__prior`;

-- Dataset split validation

SELECT
    eval_set,
    COUNT(*) AS total_orders
FROM `instacart-data-warehouse.instacart_raw.orders`
GROUP BY eval_set
ORDER BY eval_set;

SELECT
    o.eval_set,
    COUNT(*) AS total_train_records
FROM `instacart-data-warehouse.instacart_raw.order_products__train` AS t
JOIN `instacart-data-warehouse.instacart_raw.orders` AS o
    ON t.order_id = o.order_id
GROUP BY o.eval_set
ORDER BY o.eval_set;

SELECT
    o.eval_set,
    COUNT(*) AS total_prior_records
FROM `instacart-data-warehouse.instacart_raw.order_products__prior` AS p
JOIN `instacart-data-warehouse.instacart_raw.orders` AS o
    ON p.order_id = o.order_id
GROUP BY o.eval_set
ORDER BY o.eval_set;

-- Product dimension: creation and validation

CREATE OR REPLACE TABLE
  `instacart-data-warehouse.instacart_dw.dim_product` AS

SELECT
    p.product_id,
    p.product_name,
    p.aisle_id,
    a.aisle AS aisle_name,
    p.department_id,
    d.department AS department_name

FROM `instacart-data-warehouse.instacart_raw.products` AS p

LEFT JOIN `instacart-data-warehouse.instacart_raw.aisles` AS a
    ON p.aisle_id = a.aisle_id

LEFT JOIN `instacart-data-warehouse.instacart_raw.departments` AS d
    ON p.department_id = d.department_id;
    
SELECT
    COUNT(*) AS total_products,
    COUNT(DISTINCT product_id) AS unique_products,
    COUNTIF(aisle_name IS NULL) AS missing_aisle_names,
    COUNTIF(department_name IS NULL) AS missing_department_names
FROM `instacart-data-warehouse.instacart_dw.dim_product`;

-- Customer dimension: creation and validation

CREATE OR REPLACE TABLE
  `instacart-data-warehouse.instacart_dw.dim_customer` AS

SELECT DISTINCT
    user_id
FROM `instacart-data-warehouse.instacart_raw.orders`;

SELECT
    COUNT(*) AS total_customers,
    COUNT(DISTINCT user_id) AS unique_customers,
    COUNTIF(user_id IS NULL) AS missing_user_ids,
    COUNT(*) - COUNT(DISTINCT user_id) AS duplicate_customers
FROM `instacart-data-warehouse.instacart_dw.dim_customer`;

-- Repeated customer validation (retained from original)

SELECT
    COUNT(*) AS total_customers,
    COUNT(DISTINCT user_id) AS unique_customers,
    COUNTIF(user_id IS NULL) AS missing_user_ids,
    COUNT(*) - COUNT(DISTINCT user_id) AS duplicate_customers
FROM `instacart-data-warehouse.instacart_dw.dim_customer`;

-- Order dimension validation (creation statement not present in source)

SELECT
    COUNT(*) AS total_orders,
    COUNT(DISTINCT order_id) AS unique_orders,
    COUNT(*) - COUNT(DISTINCT order_id) AS duplicate_orders,
    COUNTIF(user_id IS NULL) AS missing_user_ids,
    COUNTIF(days_since_prior_order IS NULL) AS missing_prior_days
FROM `instacart-data-warehouse.instacart_dw.dim_order`;

-- Fact table: combine prior and train records

CREATE OR REPLACE TABLE
  `instacart-data-warehouse.instacart_dw.fact_order_products` AS

SELECT
    order_id,
    product_id,
    add_to_cart_order,
    reordered,
    'prior' AS source_dataset
FROM `instacart-data-warehouse.instacart_raw.order_products__prior`

UNION ALL

SELECT
    order_id,
    product_id,
    add_to_cart_order,
    reordered,
    'train' AS source_dataset
FROM `instacart-data-warehouse.instacart_raw.order_products__train`;

-- Fact table validation

SELECT
    source_dataset,
    COUNT(*) AS total_records,
    COUNTIF(order_id IS NULL) AS missing_order_ids,
    COUNTIF(product_id IS NULL) AS missing_product_ids
FROM `instacart-data-warehouse.instacart_dw.fact_order_products`
GROUP BY source_dataset
ORDER BY source_dataset;

SELECT
    COUNT(*) AS total_fact_records,
    COUNTIF(o.order_id IS NULL) AS unmatched_orders,
    COUNTIF(p.product_id IS NULL) AS unmatched_products
FROM `instacart-data-warehouse.instacart_dw.fact_order_products` AS f
LEFT JOIN `instacart-data-warehouse.instacart_dw.dim_order` AS o
    ON f.order_id = o.order_id
LEFT JOIN `instacart-data-warehouse.instacart_dw.dim_product` AS p
    ON f.product_id = p.product_id;
    
WITH unique_pairs AS (
    SELECT
        order_id,
        product_id
    FROM `instacart-data-warehouse.instacart_dw.fact_order_products`
    GROUP BY order_id, product_id
)

SELECT
    (SELECT COUNT(*)
     FROM `instacart-data-warehouse.instacart_dw.fact_order_products`)
        AS total_fact_records,
    COUNT(*) AS unique_order_product_pairs,
    (SELECT COUNT(*)
     FROM `instacart-data-warehouse.instacart_dw.fact_order_products`)
        - COUNT(*) AS duplicate_records
FROM unique_pairs;
