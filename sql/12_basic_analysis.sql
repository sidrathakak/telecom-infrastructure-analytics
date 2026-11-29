-- 1. Count sites by cluster
SELECT cluster_id, COUNT(site_id) AS total_sites
FROM sites
GROUP BY cluster_id;


-- 2. Count sites by operational status
SELECT operational_status, COUNT(site_id) AS total_sites
FROM sites
GROUP BY operational_status;


-- 3. Count faults by severity
SELECT severity, COUNT(fault_id) AS total_faults
FROM faults
GROUP BY severity;


-- 4. Count faults by resolution status
SELECT resolution_status, COUNT(fault_id) AS total_faults
FROM faults
GROUP BY resolution_status;


-- 5. Count maintenance activities by type
SELECT maintenance_type, COUNT(maintenance_id) AS total_activities
FROM maintenance
GROUP BY maintenance_type;
