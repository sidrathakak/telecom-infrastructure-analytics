-- Insert 100 fictional telecom sites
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
