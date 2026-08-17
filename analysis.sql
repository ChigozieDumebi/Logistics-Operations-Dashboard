-- Portfolio Case Study: Logistics Operations Dashboard
-- This uses a simulated Lagos last-mile delivery dataset.

-- Table assumed:
-- deliveries(
--   order_id,
--   order_date,
--   route,
--   vehicle_type,
--   delivery_status,
--   reason_for_delay,
--   delivery_cost,
--   utilization_pct,
--   planned_delivery_hours,
--   actual_delivery_hours
-- );

-- 1. Which routes have the highest late-delivery rate?

SELECT
  route,
  COUNT(*) AS total_deliveries,
  SUM(CASE WHEN delivery_status = 'Late' THEN 1 ELSE 0 END) AS late_deliveries,
  ROUND(
    100.0 * SUM(CASE WHEN delivery_status = 'Late' THEN 1 ELSE 0 END)
    / COUNT(*),
    1
  ) AS late_delivery_rate_pct
FROM deliveries
GROUP BY route
ORDER BY late_delivery_rate_pct DESC;


-- 2. What are the leading causes of late or failed deliveries?

SELECT
  reason_for_delay,
  COUNT(*) AS affected_deliveries
FROM deliveries
WHERE delivery_status IN ('Late', 'Failed')
GROUP BY reason_for_delay
ORDER BY affected_deliveries DESC;


-- 3. How do cost and utilization differ by vehicle type?

SELECT
  vehicle_type,
  ROUND(AVG(delivery_cost), 0) AS average_cost_per_delivery,
  ROUND(AVG(utilization_pct), 1) AS average_utilization_pct,
  COUNT(*) AS total_deliveries
FROM deliveries
GROUP BY vehicle_type
ORDER BY average_cost_per_delivery DESC;


-- 4. Which deliveries exceeded the planned ETA?

SELECT
  order_id,
  route,
  vehicle_type,
  planned_delivery_hours,
  actual_delivery_hours,
  actual_delivery_hours - planned_delivery_hours AS hours_over_eta,
  reason_for_delay
FROM deliveries
WHERE actual_delivery_hours > planned_delivery_hours
ORDER BY hours_over_eta DESC;