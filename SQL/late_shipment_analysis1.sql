-- What percentage of shipments are delivered on time and what percentage are delayed?
SELECT COUNT(*) AS Total_Shipments,
COUNT(*) FILTER (WHERE reached_on_time_y_n = 0) as on_time_shipments,
COUNT(*) FILTER (WHERE reached_on_time_y_n = 1) as late_shipments,
ROUND(100.0 * COUNT(*) FILTER (WHERE reached_on_time_y_n = 0)/COUNT(*),2) AS on_time_delivery_rate,
ROUND(100.0 * COUNT(*) FILTER (WHERE reached_on_time_y_n = 1)/COUNT(*),2) AS late_delivery_rate
FROM DELIVERIES_CLEANED;

SELECT
    ROUND(AVG(customer_rating), 2) AS avg_customer_rating,
    ROUND(AVG(customer_care_calls), 2) AS avg_customer_care_calls,
    ROUND(AVG(cost_of_the_product), 2) AS avg_product_cost,
    ROUND(AVG(discount_offered), 2) AS avg_discount,
    ROUND(AVG(weight_in_gms), 2) AS avg_shipment_weight,
    ROUND(AVG(prior_purchases), 2) AS avg_prior_purchases
FROM deliveries_cleaned;

SELECT
    CASE
        WHEN reached_on_time_y_n = 0 THEN 'On Time'
        WHEN reached_on_time_y_n = 1 THEN 'Late'
        ELSE 'Unknown'
    END AS delivery_status,
    COUNT(*) AS shipment_count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM deliveries_cleaned
GROUP BY reached_on_time_y_n
ORDER BY reached_on_time_y_n;

-- Does the warehouse block have an association with late deliveries?
SELECT
    warehouse_block,
    COUNT(*) AS total_shipments,
    COUNT(*) FILTER (
        WHERE reached_on_time_y_n = 0
    ) AS on_time_shipments,
    COUNT(*) FILTER (
        WHERE reached_on_time_y_n = 1
    ) AS late_shipments,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE reached_on_time_y_n = 1
        ) / COUNT(*),
        2
    ) AS late_delivery_rate
FROM deliveries_cleaned
GROUP BY warehouse_block
ORDER BY late_delivery_rate DESC;

-- Does the shipment mode have an association with late deliveries?
SELECT
    mode_of_shipment,
    COUNT(*) AS total_shipments,
    COUNT(*) FILTER (
        WHERE reached_on_time_y_n = 0
    ) AS on_time_shipments,
    COUNT(*) FILTER (
        WHERE reached_on_time_y_n = 1
    ) AS late_shipments,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE reached_on_time_y_n = 1
        ) / COUNT(*),
        2
    ) AS late_delivery_rate
FROM deliveries_cleaned
GROUP BY mode_of_shipment
ORDER BY late_delivery_rate DESC;

-- Are heavier shipments more likely to be delayed?
SELECT
    CASE
        WHEN weight_in_gms < 2000 THEN 'Light'
        WHEN weight_in_gms < 4000 THEN 'Medium'
        ELSE 'Heavy'
    END AS weight_category,

    COUNT(*) AS total_shipments,
    MIN(weight_in_gms) AS minimum_weight,
    MAX(weight_in_gms) AS maximum_weight,
    ROUND(AVG(weight_in_gms), 2) AS average_weight

FROM deliveries_cleaned
GROUP BY weight_category
ORDER BY MIN(weight_in_gms);

-- Do shipments with higher discounts have a different late-delivery rate?
SELECT
    CASE
        WHEN discount_offered < 10 THEN 'Low Discount'
        WHEN discount_offered < 20 THEN 'Medium Discount'
        ELSE 'High Discount'
    END AS discount_category,
    COUNT(*) AS total_shipments,
    COUNT(*) FILTER (WHERE reached_on_time_y_n = 1) AS late_shipments,
    ROUND(100.0 * COUNT(*) FILTER (WHERE reached_on_time_y_n = 1) / COUNT(*),2) AS late_delivery_rate

FROM deliveries_cleaned
GROUP BY discount_category
ORDER BY late_delivery_rate DESC;

SELECT
    MIN(discount_offered) AS minimum_discount,
    MAX(discount_offered) AS maximum_discount,
    COUNT(DISTINCT discount_offered) AS distinct_discount_values,
    COUNT(*) FILTER (
        WHERE discount_offered >= 20
    ) AS high_discount_shipments,
    COUNT(*) FILTER (
        WHERE discount_offered >= 20
          AND reached_on_time_y_n = 0
    ) AS high_discount_on_time,
    COUNT(*) FILTER (
        WHERE discount_offered >= 20
          AND reached_on_time_y_n = 1
    ) AS high_discount_late
FROM deliveries_cleaned;

-- Do shipments associated with more customer care calls have high delivery rates?
SELECT customer_care_calls,
COUNT(*) AS Total_Shipments,
COUNT(*) FILTER (WHERE reached_on_time_y_n = 1) as late_shipments,
ROUND(100.0 * COUNT(*) FILTER (WHERE reached_on_time_y_n = 0)/COUNT(*),2) AS on_time_delivery_rate,
ROUND(100.0 * COUNT(*) FILTER (WHERE reached_on_time_y_n = 1)/COUNT(*),2) AS late_delivery_rate
FROM deliveries_cleaned
GROUP BY customer_care_calls
ORDER BY customer_care_calls;

-- Do customers give different ratings for on-time and late shipments?
SELECT
    CASE
        WHEN reached_on_time_y_n = 0 THEN 'On Time'
        WHEN reached_on_time_y_n = 1 THEN 'Late'
    END AS delivery_status,
    COUNT(*) AS total_shipments,
    ROUND(AVG(customer_rating), 2) AS average_customer_rating

FROM deliveries_cleaned
GROUP BY reached_on_time_y_n
ORDER BY reached_on_time_y_n;

-- Do repeat customers experience different delivery outcomes compared with customers who have fewer prior purchases?
SELECT
    CASE
        WHEN prior_purchases <= 2 THEN 'Low Purchase History'
        WHEN prior_purchases <= 5 THEN 'Medium Purchase History'
        ELSE 'High Purchase History'
    END AS purchase_category,
    COUNT(*) AS total_shipments,
    COUNT(*) FILTER (WHERE reached_on_time_y_n = 1) AS late_shipments,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE reached_on_time_y_n = 1
        ) / COUNT(*),
        2
    ) AS late_delivery_rate

FROM deliveries_cleaned
GROUP BY purchase_category
ORDER BY late_delivery_rate DESC;

-- Is there any difference in delivery performance between male and female customers?
SELECT
    gender,
    COUNT(*) AS total_shipments,
    COUNT(*) FILTER (
        WHERE reached_on_time_y_n = 0
    ) AS on_time_shipments,
    COUNT(*) FILTER (
        WHERE reached_on_time_y_n = 1
    ) AS late_shipments,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE reached_on_time_y_n = 1
        ) / COUNT(*),
        2
    ) AS late_delivery_rate

FROM deliveries_cleaned
GROUP BY gender
ORDER BY late_delivery_rate DESC;

-- Are higher value products associated with different delivery outcomes?
SELECT
    CASE
        WHEN cost_of_the_product < 150 THEN 'Low Cost'
        WHEN cost_of_the_product < 250 THEN 'Medium Cost'
        ELSE 'High Cost'
    END AS product_cost_category,
    COUNT(*) AS total_shipments,
    COUNT(*) FILTER (
        WHERE reached_on_time_y_n = 0
    ) AS on_time_shipments,
    COUNT(*) FILTER (
        WHERE reached_on_time_y_n = 1
    ) AS late_shipments,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE reached_on_time_y_n = 1
        ) / COUNT(*),
        2
    ) AS late_delivery_rate,
    ROUND(
        AVG(cost_of_the_product),
        2
    ) AS average_product_cost

FROM deliveries_cleaned
GROUP BY product_cost_category
ORDER BY late_delivery_rate DESC;


SELECT
    CASE
        WHEN cost_of_the_product < 150 THEN 'Low Cost'
        WHEN cost_of_the_product < 250 THEN 'Medium Cost'
        ELSE 'High Cost'
    END AS product_cost_category,
    COUNT(*) AS total_shipments,
    COUNT(*) FILTER (
        WHERE reached_on_time_y_n = 0
    ) AS on_time_shipments,
    COUNT(*) FILTER (
        WHERE reached_on_time_y_n = 1
    ) AS late_shipments,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE reached_on_time_y_n = 1
        ) / COUNT(*),
        2
    ) AS late_delivery_rate,
    ROUND(
        AVG(cost_of_the_product),
        2
    ) AS average_product_cost

FROM deliveries_cleaned
GROUP BY product_cost_category
ORDER BY late_delivery_rate DESC;

SELECT
    CASE
        WHEN reached_on_time_y_n = 0 THEN 'On Time'
        WHEN reached_on_time_y_n = 1 THEN 'Late'
    END AS delivery_status,
    COUNT(*) AS total_shipments,
    ROUND(AVG(cost_of_the_product),2) AS average_product_cost,
    ROUND(MIN(cost_of_the_product),2) AS minimum_product_cost,
    ROUND(MAX(cost_of_the_product),2) AS maximum_product_cost

FROM deliveries_cleaned
GROUP BY reached_on_time_y_n
ORDER BY reached_on_time_y_n;