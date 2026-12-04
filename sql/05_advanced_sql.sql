
-- 1. CASE Statement
-- Classifying sites based on operational status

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
