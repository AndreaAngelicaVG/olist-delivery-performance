-- Project: Olist Delivery Performance Analysis
-- Analysis: 04 - On-Time Delivery
--
-- Objective:
-- Understand what percentage of Olist's completed deliveries met the promised delivery date.
--
-- Source: olist_full_dataset.olist_orders_dataset
--
-- Methodology:
-- To calculate the percentage of Olist's completed deliveries that met the promised delivery date I only used the orders with the status
-- "delivered" and with a known actual delivery date. 
-- I'm considering as Hit Orders orders that were delivered before or on the date that was promised.
-- The percentage of On-Time Delivery was calculated using the average of "Hit Orders". 

WITH resume_performance AS (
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
  ROUND(AVG(
  CASE
    WHEN order_performance = 'Early' OR order_performance = 'On Time' THEN 1
    ELSE 0
  END * 100
  ),2) AS OTD
FROM resume_performance;
