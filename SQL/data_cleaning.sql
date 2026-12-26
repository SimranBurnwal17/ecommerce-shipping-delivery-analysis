CREATE DATABASE ECOMMERCE_DELIVERY_ANALYSIS

DROP TABLE IF EXISTS deliveries

CREATE TABLE deliveries (
    id INTEGER PRIMARY KEY,
    warehouse_block VARCHAR(10),
    mode_of_shipment VARCHAR(30),
    customer_care_calls INTEGER,
    customer_rating INTEGER,
    cost_of_the_product NUMERIC(10,2),
    prior_purchases INTEGER,
    product_importance VARCHAR(20),
    gender VARCHAR(10),
    discount_offered NUMERIC(10,2),
    weight_in_gms INTEGER,
    reached_on_time_y_n INTEGER
);

SELECT COUNT(*) FROM DELIVERIES;

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT id) AS unique_ids
FROM deliveries;

SELECT
    COUNT(*) AS total_rows,
    COUNT(*) FILTER (WHERE id IS NULL) AS missing_id,
    COUNT(*) FILTER (WHERE warehouse_block IS NULL) AS missing_warehouse,
    COUNT(*) FILTER (WHERE mode_of_shipment IS NULL) AS missing_shipment_mode,
    COUNT(*) FILTER (WHERE customer_care_calls IS NULL) AS missing_care_calls,
    COUNT(*) FILTER (WHERE customer_rating IS NULL) AS missing_rating,
    COUNT(*) FILTER (WHERE cost_of_the_product IS NULL) AS missing_product_cost,
    COUNT(*) FILTER (WHERE prior_purchases IS NULL) AS missing_prior_purchases,
    COUNT(*) FILTER (WHERE product_importance IS NULL) AS missing_importance,
    COUNT(*) FILTER (WHERE gender IS NULL) AS missing_gender,
    COUNT(*) FILTER (WHERE discount_offered IS NULL) AS missing_discount,
    COUNT(*) FILTER (WHERE weight_in_gms IS NULL) AS missing_weight,
    COUNT(*) FILTER (WHERE reached_on_time_y_n IS NULL) AS missing_delivery_status
FROM deliveries;

SELECT
    id,
    COUNT(*) AS occurrence_count
FROM deliveries
GROUP BY id
HAVING COUNT(*) > 1;

SELECT
    warehouse_block,
    COUNT(*) AS shipment_count
FROM deliveries
GROUP BY warehouse_block
ORDER BY warehouse_block;

SELECT
    mode_of_shipment,
    COUNT(*) AS shipment_count
FROM deliveries
GROUP BY mode_of_shipment
ORDER BY shipment_count DESC;

SELECT
    product_importance,
    COUNT(*) AS shipment_count
FROM deliveries
GROUP BY product_importance
ORDER BY shipment_count DESC;

SELECT
    gender,
    COUNT(*) AS shipment_count
FROM deliveries
GROUP BY gender
ORDER BY gender;

SELECT
    reached_on_time_y_n,
    COUNT(*) AS shipment_count
FROM deliveries
GROUP BY reached_on_time_y_n
ORDER BY reached_on_time_y_n;

SELECT
    COUNT(*) FILTER (WHERE customer_care_calls < 0) AS negative_care_calls,
    COUNT(*) FILTER (WHERE customer_rating NOT BETWEEN 1 AND 5) AS invalid_ratings,
    COUNT(*) FILTER (WHERE cost_of_the_product <= 0) AS invalid_product_cost,
    COUNT(*) FILTER (WHERE prior_purchases < 0) AS negative_prior_purchases,
    COUNT(*) FILTER (WHERE discount_offered < 0) AS negative_discounts,
    COUNT(*) FILTER (WHERE weight_in_gms <= 0) AS invalid_weights,
    COUNT(*) FILTER (
        WHERE reached_on_time_y_n NOT IN (0, 1)
    ) AS invalid_delivery_status
FROM deliveries;

CREATE OR REPLACE VIEW deliveries_cleaned AS
SELECT
    id,
    UPPER(TRIM(warehouse_block)) AS warehouse_block,
    INITCAP(TRIM(mode_of_shipment)) AS mode_of_shipment,
    customer_care_calls,
    customer_rating,
    cost_of_the_product,
    prior_purchases,
    INITCAP(TRIM(product_importance)) AS product_importance,
    UPPER(TRIM(gender)) AS gender,
    discount_offered,
    weight_in_gms,
    reached_on_time_y_n
FROM deliveries;

SELECT
    (SELECT COUNT(*) FROM deliveries) AS original_rows,
    (SELECT COUNT(*) FROM deliveries_cleaned) AS cleaned_rows;

SELECT DISTINCT mode_of_shipment
FROM deliveries_cleaned
ORDER BY mode_of_shipment;

SELECT DISTINCT product_importance
FROM deliveries_cleaned
ORDER BY product_importance;

SELECT DISTINCT warehouse_block
FROM deliveries_cleaned
ORDER BY warehouse_block;

SELECT
    COUNT(*) FILTER (
        WHERE warehouse_block IS NULL OR TRIM(warehouse_block) = ''
    ) AS blank_warehouse,
    COUNT(*) FILTER (
        WHERE mode_of_shipment IS NULL OR TRIM(mode_of_shipment) = ''
    ) AS blank_shipment_mode,
    COUNT(*) FILTER (
        WHERE product_importance IS NULL OR TRIM(product_importance) = ''
    ) AS blank_importance,
    COUNT(*) FILTER (
        WHERE gender IS NULL OR TRIM(gender) = ''
    ) AS blank_gender
FROM deliveries;