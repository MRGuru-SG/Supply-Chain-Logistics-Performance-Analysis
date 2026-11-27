-- ============================================================================
-- Supply Chain & Logistics Performance Cockpit - SQL Analysis Queries
-- Author: Gurubalan S
-- Description: SLA, OTIF %, Carrier Delay, Warehouse Bottleneck & Route Queries
-- ============================================================================

-- 1. Executive KPI Summary (Overall Shipments, OTIF %, Delay Rate, Freight Cost)
SELECT 
    COUNT(shipment_id) AS total_shipments,
    ROUND(SUM(CASE WHEN is_otif = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(shipment_id), 2) AS overall_otif_pct,
    ROUND(SUM(CASE WHEN delivery_status = 'Delayed' THEN 1 ELSE 0 END) * 100.0 / COUNT(shipment_id), 2) AS delay_rate_pct,
    ROUND(AVG(delivery_days), 2) AS avg_delivery_days,
    ROUND(SUM(shipping_cost) / 1000000.0, 2) AS total_freight_spend_millions
FROM fact_shipments;

-- 2. Monthly Seasonality & OTIF Trend (Identifies Feb & Nov Dips at 80.84%)
SELECT 
    d.year_num,
    d.month_num,
    d.month_name,
    COUNT(f.shipment_id) AS monthly_shipments,
    ROUND(SUM(CASE WHEN f.is_otif = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(f.shipment_id), 2) AS monthly_otif_pct,
    ROUND(SUM(CASE WHEN f.delivery_status = 'Delayed' THEN 1 ELSE 0 END) * 100.0 / COUNT(f.shipment_id), 2) AS monthly_delay_pct
FROM fact_shipments f
JOIN dim_date d ON f.order_date_key = d.date_key
GROUP BY d.year_num, d.month_num, d.month_name
ORDER BY d.year_num, d.month_num;

-- 3. Carrier SLA & Speed-vs-Reliability Benchmarking (8 Carriers)
SELECT 
    c.carrier_name,
    COUNT(f.shipment_id) AS total_shipments,
    ROUND(SUM(CASE WHEN f.is_otif = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(f.shipment_id), 2) AS otif_pct,
    ROUND(SUM(CASE WHEN f.delivery_status = 'Delayed' THEN 1 ELSE 0 END) * 100.0 / COUNT(f.shipment_id), 2) AS delay_rate_pct,
    ROUND(AVG(f.delivery_days), 2) AS avg_transit_days,
    ROUND(SUM(f.shipping_cost) / 1000000.0, 2) AS freight_spend_millions
FROM fact_shipments f
JOIN dim_carriers c ON f.carrier_id = c.carrier_id
GROUP BY c.carrier_name
ORDER BY otif_pct DESC;

-- 4. Origin Warehouse Dispatch Bottleneck Ranking (12 Fulfillment Hubs)
SELECT 
    w.warehouse_name,
    w.warehouse_city,
    COUNT(f.shipment_id) AS dispatched_orders,
    ROUND(SUM(CASE WHEN f.delivery_status = 'Delayed' THEN 1 ELSE 0 END) * 100.0 / COUNT(f.shipment_id), 2) AS origin_delay_rate_pct,
    ROUND(SUM(CASE WHEN f.is_otif = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(f.shipment_id), 2) AS otif_pct
FROM fact_shipments f
JOIN dim_warehouses w ON f.warehouse_id = w.warehouse_id
GROUP BY w.warehouse_name, w.warehouse_city
ORDER BY origin_delay_rate_pct DESC;

-- 5. Destination City & Metro Congestion Hotspots (20 Indian Cities)
SELECT 
    cu.city,
    cu.state,
    COUNT(f.shipment_id) AS total_deliveries,
    ROUND(SUM(CASE WHEN f.delivery_status = 'Delayed' THEN 1 ELSE 0 END) * 100.0 / COUNT(f.shipment_id), 2) AS city_delay_rate_pct,
    ROUND(AVG(f.delivery_days), 2) AS avg_delivery_days
FROM fact_shipments f
JOIN dim_customers cu ON f.customer_id = cu.customer_id
GROUP BY cu.city, cu.state
ORDER BY city_delay_rate_pct DESC;