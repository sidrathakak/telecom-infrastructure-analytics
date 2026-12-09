
-- =====================================================
-- PROJECT: TELECOM INFRASTRUCTURE OPERATIONS ANALYTICS
-- FILE: 04_joins.sql
-- PURPOSE: Relational analysis using SQL JOINs
-- MYSQL 8.0+
-- =====================================================

USE MYDATA;

-- QUERY 1: Display sites with their cluster information

SELECT
    S.site_code,
    S.zone,
    S.site_type,
    S.operational_status,
    C.cluster_name,
    C.region,
    C.cluster_manager
FROM sites S
INNER JOIN clusters C
    ON S.cluster_id = C.cluster_id
ORDER BY C.cluster_name, S.site_code;

-- Expected result: 100 rows


-- QUERY 2: Identify clusters without assigned sites

SELECT
    C.cluster_id,
    C.cluster_name,
    C.region,
    C.cluster_manager
FROM clusters C
LEFT JOIN sites S
    ON C.cluster_id = S.cluster_id
WHERE S.site_id IS NULL;

-- Expected result: 0 rows


-- QUERY 3: Identify sites without recorded fault records

SELECT
    S.site_id,
    S.site_code,
    S.cluster_id,
    S.operational_status
FROM sites S
LEFT JOIN faults F
    ON S.site_id = F.site_id
WHERE F.fault_id IS NULL
ORDER BY S.site_id;

-- Expected result: 80 rows


-- QUERY 4: Display fault details with site
-- and technician information

SELECT
    F.fault_id,
    S.site_code,
    F.fault_type,
    F.severity,
    T.technician_code,
    T.specialization,
    F.resolution_status
FROM faults F
INNER JOIN sites S
    ON F.site_id = S.site_id
LEFT JOIN technicians T
    ON F.technician_id = T.technician_id
ORDER BY F.fault_id;

-- Expected result: 20 rows


-- QUERY 5: Display maintenance details
-- with site and vendor information

SELECT
    M.maintenance_id,
    S.site_code,
    M.maintenance_type,
    M.maintenance_date,
    V.vendor_code,
    V.service_category,
    M.maintenance_status
FROM maintenance M
INNER JOIN sites S
    ON M.site_id = S.site_id
LEFT JOIN vendors V
    ON M.vendor_id = V.vendor_id
ORDER BY M.maintenance_date;

-- Expected result: 20 rows


-- QUERY 6: Count faults assigned to each technician

SELECT
    T.technician_code,
    T.specialization,
    COUNT(F.fault_id) AS total_faults
FROM technicians T
LEFT JOIN faults F
    ON T.technician_id = F.technician_id
GROUP BY
    T.technician_id,
    T.technician_code,
    T.specialization
ORDER BY total_faults DESC;

-- Expected result: 10 rows

