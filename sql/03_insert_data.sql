-- 1.INSERT DATA INTO Clusters
INSERT INTO clusters
(cluster_name, region, cluster_manager)
VALUES
('Cluster Alpha', 'Region-001', 'Manager-001'),
('Cluster Beta', 'Region-002', 'Manager-002'),
('Cluster Gamma', 'Region-003', 'Manager-003'),
('Cluster Delta', 'Region-004', 'Manager-004'),
('Cluster Epsilon', 'Region-005', 'Manager-005');

-- 2.Insert 100 fictional telecom sites
-- 20 sites assigned to each cluster

INSERT INTO sites
(site_code, cluster_id, zone, site_type,
 operational_status, installation_date)
VALUES

-- CLUSTER ALPHA (20 SITES)

('Site-001', 1, 'Zone-001', 'Ground Based', 'Active', '2024-01-15'),
('Site-002', 1, 'Zone-002', 'Rooftop', 'Active', '2024-02-10'),
('Site-003', 1, 'Zone-003', 'Ground Based', 'Active', '2024-03-05'),
('Site-004', 1, 'Zone-004', 'Rooftop', 'Under Maintenance', '2024-04-12'),
('Site-005', 1, 'Zone-005', 'Ground Based', 'Active', '2024-05-20'),
('Site-006', 1, 'Zone-006', 'Rooftop', 'Active', '2024-06-18'),
('Site-007', 1, 'Zone-007', 'Ground Based', 'Active', '2024-07-22'),
('Site-008', 1, 'Zone-008', 'Rooftop', 'Active', '2024-08-14'),
('Site-009', 1, 'Zone-009', 'Ground Based', 'Active', '2024-09-09'),
('Site-010', 1, 'Zone-010', 'Rooftop', 'Active', '2024-10-11'),
('Site-011', 1, 'Zone-001', 'Ground Based', 'Active', '2024-01-19'),
('Site-012', 1, 'Zone-002', 'Rooftop', 'Active', '2024-02-21'),
('Site-013', 1, 'Zone-003', 'Ground Based', 'Active', '2024-03-17'),
('Site-014', 1, 'Zone-004', 'Rooftop', 'Active', '2024-04-25'),
('Site-015', 1, 'Zone-005', 'Ground Based', 'Active', '2024-05-13'),
('Site-016', 1, 'Zone-006', 'Rooftop', 'Under Maintenance', '2024-06-27'),
('Site-017', 1, 'Zone-007', 'Ground Based', 'Active', '2024-07-16'),
('Site-018', 1, 'Zone-008', 'Rooftop', 'Active', '2024-08-23'),
('Site-019', 1, 'Zone-009', 'Ground Based', 'Active', '2024-09-12'),
('Site-020', 1, 'Zone-010', 'Rooftop', 'Active', '2024-10-29'),

-- CLUSTER BETA (20 SITES)

('Site-021', 2, 'Zone-001', 'Ground Based', 'Active', '2024-01-12'),
('Site-022', 2, 'Zone-002', 'Rooftop', 'Active', '2024-02-17'),
('Site-023', 2, 'Zone-003', 'Ground Based', 'Active', '2024-03-21'),
('Site-024', 2, 'Zone-004', 'Rooftop', 'Active', '2024-04-08'),
('Site-025', 2, 'Zone-005', 'Ground Based', 'Under Maintenance', '2024-05-19'),
('Site-026', 2, 'Zone-006', 'Rooftop', 'Active', '2024-06-11'),
('Site-027', 2, 'Zone-007', 'Ground Based', 'Active', '2024-07-25'),
('Site-028', 2, 'Zone-008', 'Rooftop', 'Active', '2024-08-16'),
('Site-029', 2, 'Zone-009', 'Ground Based', 'Active', '2024-09-18'),
('Site-030', 2, 'Zone-010', 'Rooftop', 'Active', '2024-10-22'),
('Site-031', 2, 'Zone-001', 'Ground Based', 'Active', '2024-01-23'),
('Site-032', 2, 'Zone-002', 'Rooftop', 'Active', '2024-02-26'),
('Site-033', 2, 'Zone-003', 'Ground Based', 'Active', '2024-03-14'),
('Site-034', 2, 'Zone-004', 'Rooftop', 'Active', '2024-04-19'),
('Site-035', 2, 'Zone-005', 'Ground Based', 'Active', '2024-05-28'),
('Site-036', 2, 'Zone-006', 'Rooftop', 'Active', '2024-06-15'),
('Site-037', 2, 'Zone-007', 'Ground Based', 'Under Maintenance', '2024-07-19'),
('Site-038', 2, 'Zone-008', 'Rooftop', 'Active', '2024-08-27'),
('Site-039', 2, 'Zone-009', 'Ground Based', 'Active', '2024-09-24'),
('Site-040', 2, 'Zone-010', 'Rooftop', 'Active', '2024-10-30'),

-- CLUSTER GAMMA (20 SITES)

('Site-041', 3, 'Zone-001', 'Ground Based', 'Active', '2024-01-08'),
('Site-042', 3, 'Zone-002', 'Rooftop', 'Active', '2024-02-12'),
('Site-043', 3, 'Zone-003', 'Ground Based', 'Active', '2024-03-19'),
('Site-044', 3, 'Zone-004', 'Rooftop', 'Active', '2024-04-23'),
('Site-045', 3, 'Zone-005', 'Ground Based', 'Active', '2024-05-16'),
('Site-046', 3, 'Zone-006', 'Rooftop', 'Under Maintenance', '2024-06-21'),
('Site-047', 3, 'Zone-007', 'Ground Based', 'Active', '2024-07-11'),
('Site-048', 3, 'Zone-008', 'Rooftop', 'Active', '2024-08-19'),
('Site-049', 3, 'Zone-009', 'Ground Based', 'Active', '2024-09-27'),
('Site-050', 3, 'Zone-010', 'Rooftop', 'Active', '2024-10-14'),
('Site-051', 3, 'Zone-001', 'Ground Based', 'Active', '2024-01-25'),
('Site-052', 3, 'Zone-002', 'Rooftop', 'Active', '2024-02-28'),
('Site-053', 3, 'Zone-003', 'Ground Based', 'Active', '2024-03-11'),
('Site-054', 3, 'Zone-004', 'Rooftop', 'Active', '2024-04-17'),
('Site-055', 3, 'Zone-005', 'Ground Based', 'Under Maintenance', '2024-05-24'),
('Site-056', 3, 'Zone-006', 'Rooftop', 'Active', '2024-06-29'),
('Site-057', 3, 'Zone-007', 'Ground Based', 'Active', '2024-07-20'),
('Site-058', 3, 'Zone-008', 'Rooftop', 'Active', '2024-08-25'),
('Site-059', 3, 'Zone-009', 'Ground Based', 'Active', '2024-09-13'),
('Site-060', 3, 'Zone-010', 'Rooftop', 'Active', '2024-10-26'),

-- CLUSTER DELTA (20 SITES)

('Site-061', 4, 'Zone-001', 'Ground Based', 'Active', '2024-01-17'),
('Site-062', 4, 'Zone-002', 'Rooftop', 'Active', '2024-02-19'),
('Site-063', 4, 'Zone-003', 'Ground Based', 'Under Maintenance', '2024-03-23'),
('Site-064', 4, 'Zone-004', 'Rooftop', 'Active', '2024-04-14'),
('Site-065', 4, 'Zone-005', 'Ground Based', 'Active', '2024-05-22'),
('Site-066', 4, 'Zone-006', 'Rooftop', 'Active', '2024-06-16'),
('Site-067', 4, 'Zone-007', 'Ground Based', 'Active', '2024-07-27'),
('Site-068', 4, 'Zone-008', 'Rooftop', 'Active', '2024-08-12'),
('Site-069', 4, 'Zone-009', 'Ground Based', 'Active', '2024-09-21'),
('Site-070', 4, 'Zone-010', 'Rooftop', 'Active', '2024-10-18'),
('Site-071', 4, 'Zone-001', 'Ground Based', 'Active', '2024-01-28'),
('Site-072', 4, 'Zone-002', 'Rooftop', 'Active', '2024-02-24'),
('Site-073', 4, 'Zone-003', 'Ground Based', 'Active', '2024-03-27'),
('Site-074', 4, 'Zone-004', 'Rooftop', 'Active', '2024-04-29'),
('Site-075', 4, 'Zone-005', 'Ground Based', 'Active', '2024-05-11'),
('Site-076', 4, 'Zone-006', 'Rooftop', 'Under Maintenance', '2024-06-24'),
('Site-077', 4, 'Zone-007', 'Ground Based', 'Active', '2024-07-14'),
('Site-078', 4, 'Zone-008', 'Rooftop', 'Active', '2024-08-21'),
('Site-079', 4, 'Zone-009', 'Ground Based', 'Active', '2024-09-29'),
('Site-080', 4, 'Zone-010', 'Rooftop', 'Active', '2024-10-25'),

-- CLUSTER EPSILON (20 SITES)

('Site-081', 5, 'Zone-001', 'Ground Based', 'Active', '2024-01-21'),
('Site-082', 5, 'Zone-002', 'Rooftop', 'Active', '2024-02-15'),
('Site-083', 5, 'Zone-003', 'Ground Based', 'Active', '2024-03-26'),
('Site-084', 5, 'Zone-004', 'Rooftop', 'Active', '2024-04-11'),
('Site-085', 5, 'Zone-005', 'Ground Based', 'Under Maintenance', '2024-05-25'),
('Site-086', 5, 'Zone-006', 'Rooftop', 'Active', '2024-06-19'),
('Site-087', 5, 'Zone-007', 'Ground Based', 'Active', '2024-07-23'),
('Site-088', 5, 'Zone-008', 'Rooftop', 'Active', '2024-08-17'),
('Site-089', 5, 'Zone-009', 'Ground Based', 'Active', '2024-09-15'),
('Site-090', 5, 'Zone-010', 'Rooftop', 'Active', '2024-10-28'),
('Site-091', 5, 'Zone-001', 'Ground Based', 'Active', '2024-01-29'),
('Site-092', 5, 'Zone-002', 'Rooftop', 'Active', '2024-02-22'),
('Site-093', 5, 'Zone-003', 'Ground Based', 'Active', '2024-03-16'),
('Site-094', 5, 'Zone-004', 'Rooftop', 'Active', '2024-04-26'),
('Site-095', 5, 'Zone-005', 'Ground Based', 'Active', '2024-05-18'),
('Site-096', 5, 'Zone-006', 'Rooftop', 'Active', '2024-06-26'),
('Site-097', 5, 'Zone-007', 'Ground Based', 'Under Maintenance', '2024-07-28'),
('Site-098', 5, 'Zone-008', 'Rooftop', 'Active', '2024-08-29'),
('Site-099', 5, 'Zone-009', 'Ground Based', 'Active', '2024-09-19'),
('Site-100', 5, 'Zone-010', 'Rooftop', 'Active', '2024-10-23');

-- Verify inserted sites

SELECT * FROM sites;

-- Count total sites

SELECT COUNT(*) AS total_sites
FROM sites;

-- 3. INSERT TOTAL Technicians
INSERT INTO technicians
(technician_code, cluster_id, specialization, availability_status)
VALUES
('Technician-001', 1, 'Power Systems', 'Available'),
('Technician-002', 1, 'Telecom Equipment', 'Available'),

('Technician-003', 2, 'Power Systems', 'Available'),
('Technician-004', 2, 'Telecom Equipment', 'On Leave'),

('Technician-005', 3, 'Power Systems', 'Available'),
('Technician-006', 3, 'Telecom Equipment', 'Available'),

('Technician-007', 4, 'Power Systems', 'On Leave'),
('Technician-008', 4, 'Telecom Equipment', 'Available'),

('Technician-009', 5, 'Power Systems', 'Available'),
('Technician-010', 5, 'Telecom Equipment', 'Available');

-- View all technicians
SELECT * FROM technicians;

-- Count total technicians
SELECT COUNT(*) AS total_technicians
FROM technicians;

-- 4. INSTER TOTAL Vendors
INSERT INTO vendors
(vendor_code, service_category, contract_status)
VALUES
('Vendor-001', 'Electrical Maintenance', 'Active'),
('Vendor-002', 'Diesel Supply', 'Active'),
('Vendor-003', 'Battery Maintenance', 'Active'),
('Vendor-004', 'Equipment Repair', 'Active'),
('Vendor-005', 'General Maintenance', 'Under Review');

-- Display vendor records
SELECT * FROM vendors;

-- Count vendors
SELECT COUNT(*) AS total_vendors
FROM vendors;


-- 5. INSERT FAULTS
INSERT INTO faults
(site_id, technician_id, vendor_id, fault_type,
 severity, reported_date, resolution_status)
VALUES

(1, 1, 1, 'Power Failure', 'High', '2026-11-01 09:30:00', 'Resolved'),
(2, 2, 2, 'Battery Fault', 'Medium', '2026-11-02 10:15:00', 'Resolved'),
(3, 1, 3, 'Generator Fault', 'High', '2026-11-03 11:00:00', 'Pending'),
(4, 2, 4, 'Equipment Failure', 'Low', '2026-11-04 12:20:00', 'Resolved'),
(5, 1, 5, 'Cooling System Fault', 'Medium', '2026-11-05 13:10:00', 'Resolved'),

(6, 3, 1, 'Power Failure', 'High', '2026-11-06 09:00:00', 'Pending'),
(7, 4, 2, 'Battery Fault', 'Low', '2026-11-07 10:30:00', 'Resolved'),
(8, 3, 3, 'Generator Fault', 'Medium', '2026-11-08 11:45:00', 'Resolved'),
(9, 4, 4, 'Equipment Failure', 'High', '2026-11-09 12:00:00', 'Pending'),
(10, 3, 5, 'Cooling System Fault', 'Low', '2026-11-10 13:30:00', 'Resolved'),

(21, 5, 1, 'Power Failure', 'High', '2026-11-11 09:15:00', 'Resolved'),
(22, 6, 2, 'Battery Fault', 'Medium', '2026-11-12 10:45:00', 'Pending'),
(23, 5, 3, 'Generator Fault', 'Low', '2026-11-13 11:30:00', 'Resolved'),
(24, 6, 4, 'Equipment Failure', 'High', '2026-11-14 12:15:00', 'Resolved'),
(25, 5, 5, 'Cooling System Fault', 'Medium', '2026-11-15 13:00:00', 'Pending'),

(41, 7, 1, 'Power Failure', 'Medium', '2026-11-16 09:20:00', 'Resolved'),
(42, 8, 2, 'Battery Fault', 'High', '2026-11-17 10:10:00', 'Pending'),
(43, 7, 3, 'Generator Fault', 'Low', '2026-11-18 11:25:00', 'Resolved'),
(44, 8, 4, 'Equipment Failure', 'Medium', '2026-11-19 12:40:00', 'Resolved'),
(45, 7, 5, 'Cooling System Fault', 'High', '2026-11-20 13:15:00', 'Pending');

-- Display fault records
SELECT * FROM faults;

-- Count total faults
SELECT COUNT(*) AS total_faults
FROM faults;

-- 6. INSERT Maintenance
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

-- 7. INSERT Power Consumption
INSERT INTO power_consumption
(site_id, record_date, energy_consumption_kwh,
 grid_availability_hours, diesel_consumption_liters,
 battery_backup_hours)
VALUES

(1, '2026-11-01', 145.50, 18.00, 12.50, 4.00),
(2, '2026-11-01', 132.75, 20.00, 8.50, 3.00),
(3, '2026-11-01', 160.00, 14.00, 18.00, 6.00),
(4, '2026-11-01', 138.25, 22.00, 5.00, 2.00),
(5, '2026-11-01', 155.00, 16.00, 15.00, 5.00),

(21, '2026-11-01', 142.00, 19.00, 10.00, 3.50),
(22, '2026-11-01', 130.50, 21.00, 6.00, 2.50),
(23, '2026-11-01', 165.25, 13.00, 20.00, 7.00),
(24, '2026-11-01', 148.00, 17.00, 14.00, 4.50),
(25, '2026-11-01', 136.75, 23.00, 4.00, 2.00),

(41, '2026-11-01', 151.00, 16.00, 16.00, 5.50),
(42, '2026-11-01', 140.25, 20.00, 9.00, 3.00),
(43, '2026-11-01', 158.50, 15.00, 17.00, 6.00),
(44, '2026-11-01', 129.00, 22.00, 5.50, 2.50),
(45, '2026-11-01', 146.75, 18.00, 11.00, 4.00),

(61, '2026-11-01', 162.00, 14.00, 19.00, 6.50),
(62, '2026-11-01', 134.50, 21.00, 7.00, 3.00),
(63, '2026-11-01', 149.25, 17.00, 13.00, 4.50),
(64, '2026-11-01', 155.75, 16.00, 15.50, 5.00),
(65, '2026-11-01', 141.00, 20.00, 8.00, 3.50);

-- Display power consumption records
SELECT * FROM power_consumption;

-- Count records
SELECT COUNT(*) AS total_power_records
FROM power_consumption;

-- 8. INSERT Site Performance
INSERT INTO site_performance
(site_id, report_date, uptime_percentage,
 downtime_hours, total_faults)
VALUES

-- CLUSTER ALPHA
(1, '2026-11-01', 99.50, 3.60, 1),
(2, '2026-11-01', 98.75, 9.00, 1),
(3, '2026-11-01', 97.50, 18.00, 1),
(4, '2026-11-01', 99.80, 1.44, 1),
(5, '2026-11-01', 96.50, 25.20, 1),

-- CLUSTER BETA
(21, '2026-11-01', 99.20, 5.76, 1),
(22, '2026-11-01', 98.00, 14.40, 1),
(23, '2026-11-01', 97.80, 15.84, 1),
(24, '2026-11-01', 99.60, 2.88, 1),
(25, '2026-11-01', 96.80, 23.04, 1),

-- CLUSTER GAMMA
(41, '2026-11-01', 99.70, 2.16, 1),
(42, '2026-11-01', 98.50, 10.80, 1),
(43, '2026-11-01', 97.20, 20.16, 1),
(44, '2026-11-01', 99.90, 0.72, 1),
(45, '2026-11-01', 96.00, 28.80, 1),

-- CLUSTER DELTA
(61, '2026-11-01', 99.40, 4.32, 1),
(62, '2026-11-01', 98.20, 12.96, 1),
(63, '2026-11-01', 97.60, 17.28, 1),
(64, '2026-11-01', 99.50, 3.60, 1),
(65, '2026-11-01', 96.70, 23.76, 1),

-- CLUSTER EPSILON
(81, '2026-11-01', 99.60, 2.88, 1),
(82, '2026-11-01', 98.40, 11.52, 1),
(83, '2026-11-01', 97.00, 21.60, 1),
(84, '2026-11-01', 99.30, 5.04, 1),
(85, '2026-11-01', 96.50, 25.20, 1);

-- Display performance records
SELECT * FROM site_performance;

-- Count records
SELECT COUNT(*) AS total_performance_records
FROM site_performance;



-- DATA VALIDATION
SELECT COUNT(*) FROM clusters;
SELECT COUNT(*) FROM sites;
SELECT COUNT(*) FROM technicians;
SELECT COUNT(*) FROM vendors;
SELECT COUNT(*) FROM faults;
SELECT COUNT(*) FROM maintenance;
SELECT COUNT(*) FROM power_consumption;
SELECT COUNT(*) FROM site_performance;



-- BASIC ANALYSIS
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
