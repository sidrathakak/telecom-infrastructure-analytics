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
