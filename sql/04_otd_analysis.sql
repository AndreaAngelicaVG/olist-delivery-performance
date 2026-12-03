-- Project: Olist Delivery Performance Analysis
-- Analysis: 04 - On-Time Delivery
--
-- Objective:
-- Understand what percentage of Olist's completed deliveries met the promised delivery date.
--
-- Source: olist_full_dataset.olist_orders_dataset
--
-- Methodology:
-- To calculate On-Time Delivery (OTD), I included only orders with
-- a 'delivered' status and a recorded actual delivery date.
-- Hit orders are defined as orders delivered on or before the promised date.
-- OTD represents the percentage of evaluated orders classified as hit orders.

WITH classified_orders AS (
  SELECT
    order_id,
    DATE(order_estimated_delivery_date) AS estimated_date,
    DATE(order_delivered_customer_date) AS actual_delivery_date,
    CASE
      WHEN DATE(order_estimated_delivery_date) = DATE(order_delivered_customer_date) THEN 'On Time'
      WHEN DATE(order_estimated_delivery_date) < DATE(order_delivered_customer_date) THEN 'Late'
      ELSE 'Early'
    END AS order_performance
  FROM `olist-ecommerce-1.olist_full_dataset.olist_orders_dataset`
  WHERE order_status = 'delivered'
    AND order_delivered_customer_date IS NOT NULL
)
SELECT 
  COUNT(*) AS total_orders,
  SUM(
    CASE
      WHEN order_performance = 'Early' OR order_performance = 'On Time' THEN 1
      ELSE 0
    END
  ) AS hit_orders,
  ROUND(
    AVG(
      CASE
        WHEN order_performance = 'Early' OR order_performance = 'On Time' THEN 1
        ELSE 0
      END * 100
    ),
    2
  ) AS OTD
FROM classified_orders;
