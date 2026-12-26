-- Are high discount shipments late because they are concentrated in particular weight categories?
WITH shipment_segments AS (
    SELECT
        CASE
            WHEN weight_in_gms < 2000 THEN 'Light'
            WHEN weight_in_gms < 4000 THEN 'Medium'
            ELSE 'Heavy'
        END AS weight_category,
        CASE
            WHEN discount_offered < 10 THEN 'Low Discount'
            WHEN discount_offered < 20 THEN 'Medium Discount'
            ELSE 'High Discount'
        END AS discount_category,
        reached_on_time_y_n
    FROM deliveries_cleaned
)
SELECT
    weight_category,
    discount_category,
    COUNT(*) AS total_shipments,
    COUNT(*) FILTER (WHERE reached_on_time_y_n = 0) AS on_time_shipments,
    COUNT(*) FILTER (WHERE reached_on_time_y_n = 1) AS late_shipments,
    ROUND(100.0 * COUNT(*) FILTER (WHERE reached_on_time_y_n = 1) / COUNT(*),2) AS late_delivery_rate
FROM shipment_segments
GROUP BY weight_category, discount_category
ORDER BY weight_category, discount_category;

SELECT
    COUNT(*) AS total_shipments,
    COUNT(*) FILTER (
        WHERE reached_on_time_y_n = 0
    ) AS on_time_shipments,
    COUNT(*) FILTER (
        WHERE reached_on_time_y_n = 1
    ) AS late_shipments
FROM deliveries_cleaned;

-- Which are the highest impact shipment segments
WITH segments AS (
    SELECT
        CASE
            WHEN weight_in_gms < 2000 THEN 'Light'
            WHEN weight_in_gms < 4000 THEN 'Medium'
            ELSE 'Heavy'
        END AS weight_category,

        CASE
            WHEN discount_offered < 10 THEN 'Low Discount'
            WHEN discount_offered < 20 THEN 'Medium Discount'
            ELSE 'High Discount'
        END AS discount_category,

        reached_on_time_y_n
    FROM deliveries_cleaned
),

segment_summary AS (
    SELECT
        weight_category,
        discount_category,
        COUNT(*) AS total_shipments,
        COUNT(*) FILTER (
            WHERE reached_on_time_y_n = 1
        ) AS late_shipments
    FROM segments
    GROUP BY weight_category, discount_category
)

SELECT
    weight_category,
    discount_category,
    total_shipments,
    late_shipments,

    ROUND(
        100.0 * late_shipments / total_shipments,
        2
    ) AS late_delivery_rate,

    ROUND(
        100.0 * late_shipments /
        SUM(late_shipments) OVER (),
        2
    ) AS contribution_to_all_late_shipments

FROM segment_summary
ORDER BY late_shipments DESC;

SELECT
    discount_offered,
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
GROUP BY discount_offered
ORDER BY discount_offered;

-- Do they prominently use a shipment mode?
SELECT
    CASE
        WHEN discount_offered <= 10 THEN 'Discount 1-10'
        ELSE 'Discount 11+'
    END AS discount_segment,
    mode_of_shipment,
    COUNT(*) AS total_shipments,
    COUNT(*) FILTER (
        WHERE reached_on_time_y_n = 1
    ) AS late_shipments,
    COUNT(*) FILTER (
        WHERE reached_on_time_y_n = 0
    ) AS on_time_shipments,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE reached_on_time_y_n = 1
        ) / COUNT(*),
        2
    ) AS late_delivery_rate
FROM deliveries_cleaned
GROUP BY
    discount_segment,
    mode_of_shipment
ORDER BY
    discount_segment,
    mode_of_shipment;

SELECT
    CASE
        WHEN discount_offered <= 10 THEN 'Discount 1-10'
        ELSE 'Discount 11+'
    END AS discount_segment,
    warehouse_block,
    COUNT(*) AS total_shipments,
    COUNT(*) FILTER (
        WHERE reached_on_time_y_n = 1
    ) AS late_shipments,
    COUNT(*) FILTER (
        WHERE reached_on_time_y_n = 0
    ) AS on_time_shipments,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE reached_on_time_y_n = 1
        ) / COUNT(*),
        2
    ) AS late_delivery_rate
FROM deliveries_cleaned
GROUP BY discount_segment, warehouse_block
ORDER BY discount_segment, warehouse_block;

SELECT
    CASE
        WHEN discount_offered <= 10 THEN 'Discount 1-10'
        ELSE 'Discount 11+'
    END AS discount_segment,
    product_importance,
    COUNT(*) AS total_shipments,
    COUNT(*) FILTER (
        WHERE reached_on_time_y_n = 1
    ) AS late_shipments,
    COUNT(*) FILTER (
        WHERE reached_on_time_y_n = 0
    ) AS on_time_shipments,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE reached_on_time_y_n = 1
        ) / COUNT(*),
        2
    ) AS late_delivery_rate
FROM deliveries_cleaned
GROUP BY discount_segment, product_importance
ORDER BY discount_segment, product_importance;

SELECT
    CASE
        WHEN discount_offered <= 10 THEN 'Discount 1-10'
        ELSE 'Discount 11+'
    END AS discount_segment,
    customer_care_calls,
    COUNT(*) AS total_shipments,
    COUNT(*) FILTER (
        WHERE reached_on_time_y_n = 1
    ) AS late_shipments,
    COUNT(*) FILTER (
        WHERE reached_on_time_y_n = 0
    ) AS on_time_shipments,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE reached_on_time_y_n = 1
        ) / COUNT(*),
        2
    ) AS late_delivery_rate
FROM deliveries_cleaned
GROUP BY discount_segment, customer_care_calls
ORDER BY discount_segment, customer_care_calls;

SELECT
    CASE
        WHEN discount_offered <= 10 THEN 'Discount 1-10'
        ELSE 'Discount 11+'
    END AS discount_segment,
    COUNT(*) AS total_shipments,
    COUNT(*) FILTER (
        WHERE reached_on_time_y_n = 1
    ) AS late_shipments,
    COUNT(*) FILTER (
        WHERE reached_on_time_y_n = 0
    ) AS on_time_shipments,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE reached_on_time_y_n = 1
        ) / COUNT(*),
        2
    ) AS late_delivery_rate,
    ROUND(
        100.0 * COUNT(*) / SUM(COUNT(*)) OVER (),
        2
    ) AS shipment_share
FROM deliveries_cleaned
GROUP BY discount_segment
ORDER BY discount_segment;

SELECT
    CASE
        WHEN weight_in_gms < 2000 THEN 'Light'
        WHEN weight_in_gms < 4000 THEN 'Medium'
        ELSE 'Heavy'
    END AS weight_category,
    COUNT(*) AS total_shipments,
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
        100.0 * COUNT(*) FILTER (
            WHERE reached_on_time_y_n = 1
        ) / SUM(COUNT(*) FILTER (
            WHERE reached_on_time_y_n = 1
        )) OVER (),
        2
    ) AS contribution_to_late_shipments
FROM deliveries_cleaned
GROUP BY weight_category
ORDER BY late_shipments DESC;

SELECT
    product_importance,
    COUNT(*) AS total_shipments,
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
        100.0 * COUNT(*) FILTER (
            WHERE reached_on_time_y_n = 1
        ) / SUM(COUNT(*) FILTER (
            WHERE reached_on_time_y_n = 1
        )) OVER (),
        2
    ) AS contribution_to_late_shipments
FROM deliveries_cleaned
GROUP BY product_importance
ORDER BY late_shipments DESC;

SELECT
    customer_care_calls,
    COUNT(*) AS total_shipments,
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
        100.0 * COUNT(*) FILTER (
            WHERE reached_on_time_y_n = 1
        ) / SUM(COUNT(*) FILTER (
            WHERE reached_on_time_y_n = 1
        )) OVER (),
        2
    ) AS contribution_to_late_shipments
FROM deliveries_cleaned
GROUP BY customer_care_calls
ORDER BY late_shipments DESC;

SELECT
    CASE
        WHEN prior_purchases <= 2 THEN 'Low (1-2)'
        WHEN prior_purchases <= 5 THEN 'Medium (3-5)'
        ELSE 'High (6+)'
    END AS purchase_segment,
    COUNT(*) AS total_shipments,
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
        100.0 * COUNT(*) FILTER (
            WHERE reached_on_time_y_n = 1
        ) / SUM(COUNT(*) FILTER (
            WHERE reached_on_time_y_n = 1
        )) OVER (),
        2
    ) AS contribution_to_late_shipments
FROM deliveries_cleaned
GROUP BY purchase_segment
ORDER BY late_shipments DESC;

SELECT
    CASE
        WHEN cost_of_the_product < 150 THEN 'Low Cost'
        WHEN cost_of_the_product < 250 THEN 'Medium Cost'
        ELSE 'High Cost'
    END AS product_cost_segment,
    COUNT(*) AS total_shipments,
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
        100.0 * COUNT(*) FILTER (
            WHERE reached_on_time_y_n = 1
        ) / SUM(COUNT(*) FILTER (
            WHERE reached_on_time_y_n = 1
        )) OVER (),
        2
    ) AS contribution_to_late_shipments
FROM deliveries_cleaned
GROUP BY product_cost_segment
ORDER BY late_shipments DESC;

SELECT
    discount_offered,
    COUNT(*) AS total_shipments,
    COUNT(*) FILTER (
        WHERE reached_on_time_y_n = 0
    ) AS on_time_shipments,
    COUNT(*) FILTER (
        WHERE reached_on_time_y_n = 1
    ) AS late_shipments
FROM deliveries_cleaned
GROUP BY discount_offered
ORDER BY discount_offered;

SELECT
    CASE
        WHEN reached_on_time_y_n = 0 THEN 'On Time'
        WHEN reached_on_time_y_n = 1 THEN 'Late'
    END AS delivery_status,
    COUNT(*) AS total_shipments,
    MIN(discount_offered) AS minimum_discount,
    MAX(discount_offered) AS maximum_discount,
    ROUND(AVG(discount_offered), 2) AS average_discount
FROM deliveries_cleaned
GROUP BY reached_on_time_y_n
ORDER BY reached_on_time_y_n;