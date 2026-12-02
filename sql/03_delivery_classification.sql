-- Project: Olist Delivery Performance Analysis
-- Analysis: 03 - Delivery Classification
--
-- Objective:
-- Understand how many orders were delivered early, on time or late.
--
-- Source: olist_full_dataset.olist_orders_dataset
--
-- Methodology:
-- First, I created a CTE to classify orders by delivery performance, including only orders with a delivered status and a recorded actual delivery date. Then, I counted the number of orders in each category.

WITH column_performance AS (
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
  order_performance,
  COUNT(*) AS count_performance
FROM column_performance
GROUP BY order_performance
ORDER BY count_performance DESC;
