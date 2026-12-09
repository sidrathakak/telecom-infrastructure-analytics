
-- =====================================================
-- PROJECT: TELECOM INFRASTRUCTURE OPERATIONS ANALYTICS
-- FILE: 06_business_analysis.sql
-- PURPOSE: Business and Operational Analysis
-- MYSQL 8.0+
-- =====================================================

USE MYDATA;


-- QUERY 1: Cluster-wise Operational Analysis

SELECT
    c.cluster_name,
    COUNT(s.site_id) AS total_sites,

    SUM(
        CASE
            WHEN s.operational_status = 'Active'
            THEN 1
            ELSE 0
        END
    ) AS active_sites,

    SUM(
        CASE
            WHEN s.operational_status = 'Under Maintenance'
            THEN 1
            ELSE 0
        END
    ) AS maintenance_sites

FROM clusters c
JOIN sites s
    ON c.cluster_id = s.cluster_id

GROUP BY c.cluster_id, c.cluster_name
ORDER BY active_sites DESC;


-- QUERY 2: Fault Severity Analysis

SELECT
    severity,
    COUNT(*) AS total_faults
FROM faults
GROUP BY severity
ORDER BY total_faults DESC;


-- QUERY 3: Technician Workload Analysis

SELECT
    t.technician_code,
    t.specialization,
    COUNT(f.fault_id) AS total_assigned_faults

FROM technicians t

LEFT JOIN faults f
    ON t.technician_id = f.technician_id

GROUP BY
    t.technician_id,
    t.technician_code,
    t.specialization

ORDER BY total_assigned_faults DESC;


-- QUERY 4: Vendor Fault Workload Analysis
-- Synthetic vendor allocations; not a performance ranking.

SELECT
    v.vendor_code,
    v.service_category,
    COUNT(f.fault_id) AS total_faults

FROM vendors v

LEFT JOIN faults f
    ON v.vendor_id = f.vendor_id

GROUP BY
    v.vendor_id,
    v.vendor_code,
    v.service_category

ORDER BY total_faults DESC;


-- QUERY 5: Maintenance Activity Analysis

SELECT
    maintenance_type,
    COUNT(*) AS total_activities
FROM maintenance
GROUP BY maintenance_type
ORDER BY total_activities DESC;


-- QUERY 6: Lowest 10 Sites by Uptime

SELECT
    s.site_code,
    c.cluster_name,
    sp.uptime_percentage,
    sp.downtime_hours
FROM site_performance sp
JOIN sites s
    ON sp.site_id = s.site_id
JOIN clusters c
    ON s.cluster_id = c.cluster_id
ORDER BY
    sp.uptime_percentage ASC,
    s.site_code
LIMIT 10;


-- QUERY 7: Cluster-wise Fault Analysis

SELECT
    c.cluster_name,
    COUNT(f.fault_id) AS total_faults
FROM clusters c
LEFT JOIN sites s
    ON c.cluster_id = s.cluster_id
LEFT JOIN faults f
    ON s.site_id = f.site_id
GROUP BY c.cluster_id, c.cluster_name
ORDER BY total_faults DESC;


-- QUERY 8: Maintenance Status Analysis

SELECT
    maintenance_status,
    COUNT(*) AS total_activities
FROM maintenance
GROUP BY maintenance_status
ORDER BY total_activities DESC;


-- QUERY 9: Top 10 Sites by Diesel Consumption

SELECT
    s.site_code,
    c.cluster_name,
    p.diesel_consumption_liters
FROM power_consumption p
JOIN sites s
    ON p.site_id = s.site_id
JOIN clusters c
    ON s.cluster_id = c.cluster_id
ORDER BY
    p.diesel_consumption_liters DESC,
    s.site_code
LIMIT 10;


-- QUERY 10: Average Uptime by Cluster

SELECT
    c.cluster_name,
    ROUND(AVG(sp.uptime_percentage), 2) AS average_uptime
FROM clusters c
JOIN sites s
    ON c.cluster_id = s.cluster_id
JOIN site_performance sp
    ON s.site_id = sp.site_id
GROUP BY c.cluster_id, c.cluster_name
ORDER BY average_uptime DESC;

