
-- =====================================================
-- PROJECT: TELECOM INFRASTRUCTURE OPERATIONS ANALYTICS
-- FILE: 05_advanced_sql.sql
-- PURPOSE: Advanced SQL Analysis
-- MYSQL 8.0+
-- =====================================================

USE MYDATA;


-- QUERY 1: Classify sites using CASE

SELECT
    site_code,
    zone,
    site_type,
    operational_status,
    CASE
        WHEN operational_status = 'Active'
            THEN 'Operational'
        WHEN operational_status = 'Under Maintenance'
            THEN 'Maintenance Required'
        ELSE 'Other'
    END AS site_category
FROM sites
ORDER BY site_code;


-- QUERY 2: Count sites by operational category

SELECT
    CASE
        WHEN operational_status = 'Active'
            THEN 'Operational'
        WHEN operational_status = 'Under Maintenance'
            THEN 'Maintenance Required'
        ELSE 'Other'
    END AS site_category,
    COUNT(*) AS total_sites
FROM sites
GROUP BY site_category
ORDER BY total_sites DESC;


-- QUERY 3: Daily fault reporting trend

SELECT
    DATE(reported_date) AS fault_date,
    COUNT(*) AS total_faults
FROM faults
GROUP BY DATE(reported_date)
ORDER BY fault_date;


-- QUERY 4: Monthly fault analysis

SELECT
    DATE_FORMAT(reported_date, '%Y-%m') AS fault_month,
    COUNT(*) AS total_faults
FROM faults
GROUP BY DATE_FORMAT(reported_date, '%Y-%m')
ORDER BY fault_month;


-- QUERY 5: Combine sites with faults and maintenance records
-- UNION removes duplicate site IDs

SELECT site_id
FROM faults

UNION

SELECT site_id
FROM maintenance

ORDER BY site_id;


-- QUERY 6: Combine fault and maintenance site records
-- UNION ALL retains duplicates

SELECT site_id
FROM faults

UNION ALL

SELECT site_id
FROM maintenance

ORDER BY site_id;


-- QUERY 7: Sites with above-average downtime

SELECT
    site_id,
    downtime_hours
FROM site_performance
WHERE downtime_hours > (
    SELECT AVG(downtime_hours)
    FROM site_performance
)
ORDER BY downtime_hours DESC;


-- QUERY 8: Average downtime by cluster using CTE

WITH cluster_downtime AS (
    SELECT
        c.cluster_name,
        AVG(sp.downtime_hours) AS average_downtime
    FROM clusters c
    JOIN sites s
        ON c.cluster_id = s.cluster_id
    JOIN site_performance sp
        ON s.site_id = sp.site_id
    GROUP BY c.cluster_name
)

SELECT
    cluster_name,
    ROUND(average_downtime, 2) AS average_downtime
FROM cluster_downtime
ORDER BY average_downtime DESC;


-- QUERY 9: Rank sites by downtime within each cluster

SELECT
    c.cluster_name,
    s.site_code,
    sp.downtime_hours,
    RANK() OVER (
        PARTITION BY c.cluster_name
        ORDER BY sp.downtime_hours DESC
    ) AS downtime_rank
FROM site_performance sp
JOIN sites s
    ON sp.site_id = s.site_id
JOIN clusters c
    ON s.cluster_id = c.cluster_id
ORDER BY
    c.cluster_name,
    downtime_rank;


-- QUERY 10: Create a site performance view

CREATE OR REPLACE VIEW site_performance_report AS
SELECT
    s.site_code,
    c.cluster_name,
    s.zone,
    s.operational_status,
    sp.uptime_percentage,
    sp.downtime_hours,
    sp.total_faults
FROM sites s
JOIN clusters c
    ON s.cluster_id = c.cluster_id
JOIN site_performance sp
    ON s.site_id = sp.site_id;


-- Retrieve data from the view

SELECT *
FROM site_performance_report
ORDER BY downtime_hours DESC;

