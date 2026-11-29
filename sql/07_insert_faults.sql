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
