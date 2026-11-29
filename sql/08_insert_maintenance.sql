INSERT INTO maintenance
(site_id, technician_id, vendor_id,
 maintenance_type, maintenance_date, maintenance_status)
VALUES

-- CLUSTER ALPHA
(1, 1, 1, 'Preventive Maintenance', '2026-11-02', 'Completed'),
(2, 2, 2, 'Battery Inspection', '2026-11-03', 'Completed'),
(3, 1, 3, 'Corrective Maintenance', '2026-11-05', 'Pending'),
(4, 2, 4, 'Equipment Inspection', '2026-11-07', 'Completed'),

-- CLUSTER BETA
(21, 3, 1, 'Preventive Maintenance', '2026-11-04', 'Completed'),
(22, 4, 2, 'Battery Inspection', '2026-11-06', 'Pending'),
(23, 3, 3, 'Corrective Maintenance', '2026-11-08', 'Completed'),
(24, 4, 4, 'Equipment Inspection', '2026-11-10', 'Completed'),

-- CLUSTER GAMMA
(41, 5, 1, 'Preventive Maintenance', '2026-11-05', 'Completed'),
(42, 6, 2, 'Battery Inspection', '2026-11-09', 'Completed'),
(43, 5, 3, 'Corrective Maintenance', '2026-11-11', 'Pending'),
(44, 6, 4, 'Equipment Inspection', '2026-11-13', 'Completed'),

-- CLUSTER DELTA
(61, 7, 1, 'Preventive Maintenance', '2026-11-06', 'Completed'),
(62, 8, 2, 'Battery Inspection', '2026-11-10', 'Pending'),
(63, 7, 3, 'Corrective Maintenance', '2026-11-12', 'Completed'),
(64, 8, 4, 'Equipment Inspection', '2026-11-15', 'Completed'),

-- CLUSTER EPSILON
(81, 9, 1, 'Preventive Maintenance', '2026-11-08', 'Completed'),
(82, 10, 2, 'Battery Inspection', '2026-11-12', 'Completed'),
(83, 9, 3, 'Corrective Maintenance', '2026-11-14', 'Pending'),
(84, 10, 4, 'Equipment Inspection', '2026-11-16', 'Completed');

-- Display maintenance records
SELECT * FROM maintenance;

-- Count maintenance records
SELECT COUNT(*) AS total_maintenance
FROM maintenance;
