
-- ============================================================
-- PROJECT: TELECOM INFRASTRUCTURE OPERATIONS ANALYTICS
-- FILE: 02_insert_data.sql
-- MYSQL 8.0+
-- ============================================================

USE MYDATA;

-- 1. INSERT CLUSTERS

INSERT INTO clusters
(cluster_name, region, cluster_manager)
VALUES
('Cluster Alpha', 'Region-001', 'Manager-001'),
('Cluster Beta', 'Region-002', 'Manager-002'),
('Cluster Gamma', 'Region-003', 'Manager-003'),
('Cluster Delta', 'Region-004', 'Manager-004'),
('Cluster Epsilon', 'Region-005', 'Manager-005');


-- 2. INSERT 100 SITES
-- 20 SITES PER CLUSTER

INSERT INTO sites
(site_code, cluster_id, zone, site_type,
 operational_status, installation_date)
VALUES
('Site-001',1,'Zone-001','Ground Based','Active','2024-01-15'),
('Site-002',1,'Zone-002','Rooftop','Active','2024-02-10'),
('Site-003',1,'Zone-003','Ground Based','Active','2024-03-05'),
('Site-004',1,'Zone-004','Rooftop','Under Maintenance','2024-04-12'),
('Site-005',1,'Zone-005','Ground Based','Active','2024-05-20'),
('Site-006',1,'Zone-006','Rooftop','Active','2024-06-18'),
('Site-007',1,'Zone-007','Ground Based','Active','2024-07-22'),
('Site-008',1,'Zone-008','Rooftop','Active','2024-08-14'),
('Site-009',1,'Zone-009','Ground Based','Active','2024-09-09'),
('Site-010',1,'Zone-010','Rooftop','Active','2024-10-11'),
('Site-011',1,'Zone-001','Ground Based','Active','2024-01-19'),
('Site-012',1,'Zone-002','Rooftop','Active','2024-02-21'),
('Site-013',1,'Zone-003','Ground Based','Active','2024-03-17'),
('Site-014',1,'Zone-004','Rooftop','Active','2024-04-25'),
('Site-015',1,'Zone-005','Ground Based','Active','2024-05-13'),
('Site-016',1,'Zone-006','Rooftop','Under Maintenance','2024-06-27'),
('Site-017',1,'Zone-007','Ground Based','Active','2024-07-16'),
('Site-018',1,'Zone-008','Rooftop','Active','2024-08-23'),
('Site-019',1,'Zone-009','Ground Based','Active','2024-09-12'),
('Site-020',1,'Zone-010','Rooftop','Active','2024-10-29'),

('Site-021',2,'Zone-001','Ground Based','Active','2024-01-12'),
('Site-022',2,'Zone-002','Rooftop','Active','2024-02-17'),
('Site-023',2,'Zone-003','Ground Based','Active','2024-03-21'),
('Site-024',2,'Zone-004','Rooftop','Active','2024-04-08'),
('Site-025',2,'Zone-005','Ground Based','Under Maintenance','2024-05-19'),
('Site-026',2,'Zone-006','Rooftop','Active','2024-06-11'),
('Site-027',2,'Zone-007','Ground Based','Active','2024-07-25'),
('Site-028',2,'Zone-008','Rooftop','Active','2024-08-16'),
('Site-029',2,'Zone-009','Ground Based','Active','2024-09-18'),
('Site-030',2,'Zone-010','Rooftop','Active','2024-10-22'),
('Site-031',2,'Zone-001','Ground Based','Active','2024-01-23'),
('Site-032',2,'Zone-002','Rooftop','Active','2024-02-26'),
('Site-033',2,'Zone-003','Ground Based','Active','2024-03-14'),
('Site-034',2,'Zone-004','Rooftop','Active','2024-04-19'),
('Site-035',2,'Zone-005','Ground Based','Active','2024-05-28'),
('Site-036',2,'Zone-006','Rooftop','Active','2024-06-15'),
('Site-037',2,'Zone-007','Ground Based','Under Maintenance','2024-07-19'),
('Site-038',2,'Zone-008','Rooftop','Active','2024-08-27'),
('Site-039',2,'Zone-009','Ground Based','Active','2024-09-24'),
('Site-040',2,'Zone-010','Rooftop','Active','2024-10-30'),

('Site-041',3,'Zone-001','Ground Based','Active','2024-01-08'),
('Site-042',3,'Zone-002','Rooftop','Active','2024-02-12'),
('Site-043',3,'Zone-003','Ground Based','Active','2024-03-19'),
('Site-044',3,'Zone-004','Rooftop','Active','2024-04-23'),
('Site-045',3,'Zone-005','Ground Based','Active','2024-05-16'),
('Site-046',3,'Zone-006','Rooftop','Under Maintenance','2024-06-21'),
('Site-047',3,'Zone-007','Ground Based','Active','2024-07-11'),
('Site-048',3,'Zone-008','Rooftop','Active','2024-08-19'),
('Site-049',3,'Zone-009','Ground Based','Active','2024-09-27'),
('Site-050',3,'Zone-010','Rooftop','Active','2024-10-14'),
('Site-051',3,'Zone-001','Ground Based','Active','2024-01-25'),
('Site-052',3,'Zone-002','Rooftop','Active','2024-02-28'),
('Site-053',3,'Zone-003','Ground Based','Active','2024-03-11'),
('Site-054',3,'Zone-004','Rooftop','Active','2024-04-17'),
('Site-055',3,'Zone-005','Ground Based','Under Maintenance','2024-05-24'),
('Site-056',3,'Zone-006','Rooftop','Active','2024-06-29'),
('Site-057',3,'Zone-007','Ground Based','Active','2024-07-20'),
('Site-058',3,'Zone-008','Rooftop','Active','2024-08-25'),
('Site-059',3,'Zone-009','Ground Based','Active','2024-09-13'),
('Site-060',3,'Zone-010','Rooftop','Active','2024-10-26'),

('Site-061',4,'Zone-001','Ground Based','Active','2024-01-17'),
('Site-062',4,'Zone-002','Rooftop','Active','2024-02-19'),
('Site-063',4,'Zone-003','Ground Based','Under Maintenance','2024-03-23'),
('Site-064',4,'Zone-004','Rooftop','Active','2024-04-14'),
('Site-065',4,'Zone-005','Ground Based','Active','2024-05-22'),
('Site-066',4,'Zone-006','Rooftop','Active','2024-06-16'),
('Site-067',4,'Zone-007','Ground Based','Active','2024-07-27'),
('Site-068',4,'Zone-008','Rooftop','Active','2024-08-12'),
('Site-069',4,'Zone-009','Ground Based','Active','2024-09-21'),
('Site-070',4,'Zone-010','Rooftop','Active','2024-10-18'),
('Site-071',4,'Zone-001','Ground Based','Active','2024-01-28'),
('Site-072',4,'Zone-002','Rooftop','Active','2024-02-24'),
('Site-073',4,'Zone-003','Ground Based','Active','2024-03-27'),
('Site-074',4,'Zone-004','Rooftop','Active','2024-04-29'),
('Site-075',4,'Zone-005','Ground Based','Active','2024-05-11'),
('Site-076',4,'Zone-006','Rooftop','Under Maintenance','2024-06-24'),
('Site-077',4,'Zone-007','Ground Based','Active','2024-07-14'),
('Site-078',4,'Zone-008','Rooftop','Active','2024-08-21'),
('Site-079',4,'Zone-009','Ground Based','Active','2024-09-29'),
('Site-080',4,'Zone-010','Rooftop','Active','2024-10-25'),

('Site-081',5,'Zone-001','Ground Based','Active','2024-01-21'),
('Site-082',5,'Zone-002','Rooftop','Active','2024-02-15'),
('Site-083',5,'Zone-003','Ground Based','Active','2024-03-26'),
('Site-084',5,'Zone-004','Rooftop','Active','2024-04-11'),
('Site-085',5,'Zone-005','Ground Based','Under Maintenance','2024-05-25'),
('Site-086',5,'Zone-006','Rooftop','Active','2024-06-19'),
('Site-087',5,'Zone-007','Ground Based','Active','2024-07-23'),
('Site-088',5,'Zone-008','Rooftop','Active','2024-08-17'),
('Site-089',5,'Zone-009','Ground Based','Active','2024-09-15'),
('Site-090',5,'Zone-010','Rooftop','Active','2024-10-28'),
('Site-091',5,'Zone-001','Ground Based','Active','2024-01-29'),
('Site-092',5,'Zone-002','Rooftop','Active','2024-02-22'),
('Site-093',5,'Zone-003','Ground Based','Active','2024-03-16'),
('Site-094',5,'Zone-004','Rooftop','Active','2024-04-26'),
('Site-095',5,'Zone-005','Ground Based','Active','2024-05-18'),
('Site-096',5,'Zone-006','Rooftop','Active','2024-06-26'),
('Site-097',5,'Zone-007','Ground Based','Under Maintenance','2024-07-28'),
('Site-098',5,'Zone-008','Rooftop','Active','2024-08-29'),
('Site-099',5,'Zone-009','Ground Based','Active','2024-09-19'),
('Site-100',5,'Zone-010','Rooftop','Active','2024-10-23');


-- 3. INSERT TECHNICIANS

INSERT INTO technicians
(technician_code, cluster_id, specialization, availability_status)
VALUES
('Technician-001',1,'Power Systems','Available'),
('Technician-002',1,'Telecom Equipment','Available'),
('Technician-003',2,'Power Systems','Available'),
('Technician-004',2,'Telecom Equipment','On Leave'),
('Technician-005',3,'Power Systems','Available'),
('Technician-006',3,'Telecom Equipment','Available'),
('Technician-007',4,'Power Systems','On Leave'),
('Technician-008',4,'Telecom Equipment','Available'),
('Technician-009',5,'Power Systems','Available'),
('Technician-010',5,'Telecom Equipment','Available');


-- 4. INSERT VENDORS

INSERT INTO vendors
(vendor_code, service_category, contract_status)
VALUES
('Vendor-001','Electrical Maintenance','Active'),
('Vendor-002','Diesel Supply','Active'),
('Vendor-003','Battery Maintenance','Active'),
('Vendor-004','Equipment Repair','Active'),
('Vendor-005','General Maintenance','Under Review');


-- 5. INSERT FAULTS
-- Vendor distribution: 2, 5, 3, 7, 3

INSERT INTO faults
(site_id, technician_id, vendor_id, fault_type,
 severity, reported_date, resolution_status)
VALUES
(1,1,1,'Power Failure','High','2026-11-01 09:30:00','Resolved'),
(2,2,1,'Battery Fault','Medium','2026-11-02 10:15:00','Resolved'),
(3,1,2,'Generator Fault','High','2026-11-03 11:00:00','Pending'),
(4,2,2,'Equipment Failure','Low','2026-11-04 12:20:00','Resolved'),
(5,1,2,'Cooling System Fault','Medium','2026-11-05 13:10:00','Resolved'),
(6,3,2,'Power Failure','High','2026-11-06 09:00:00','Pending'),
(7,4,2,'Battery Fault','Low','2026-11-07 10:30:00','Resolved'),
(8,3,3,'Generator Fault','Medium','2026-11-08 11:45:00','Resolved'),
(9,4,3,'Equipment Failure','High','2026-11-09 12:00:00','Pending'),
(10,3,3,'Cooling System Fault','Low','2026-11-10 13:30:00','Resolved'),
(21,5,4,'Power Failure','High','2026-11-11 09:15:00','Resolved'),
(22,6,4,'Battery Fault','Medium','2026-11-12 10:45:00','Pending'),
(23,5,4,'Generator Fault','Low','2026-11-13 11:30:00','Resolved'),
(24,6,4,'Equipment Failure','High','2026-11-14 12:15:00','Resolved'),
(25,5,4,'Cooling System Fault','Medium','2026-11-15 13:00:00','Pending'),
(41,7,4,'Power Failure','Medium','2026-11-16 09:20:00','Resolved'),
(42,8,4,'Battery Fault','High','2026-11-17 10:10:00','Pending'),
(43,7,5,'Generator Fault','Low','2026-11-18 11:25:00','Resolved'),
(44,8,5,'Equipment Failure','Medium','2026-11-19 12:40:00','Resolved'),
(45,7,5,'Cooling System Fault','High','2026-11-20 13:15:00','Pending');


-- 6. INSERT MAINTENANCE
-- Vendor distribution: 3, 2, 6, 4, 5

INSERT INTO maintenance
(site_id, technician_id, vendor_id,
 maintenance_type, maintenance_date, maintenance_status)
VALUES
(1,1,1,'Preventive Maintenance','2026-11-02','Completed'),
(2,2,1,'Battery Inspection','2026-11-03','Completed'),
(3,1,1,'Corrective Maintenance','2026-11-05','Pending'),
(4,2,2,'Equipment Inspection','2026-11-07','Completed'),
(21,3,2,'Preventive Maintenance','2026-11-04','Completed'),
(22,4,3,'Battery Inspection','2026-11-06','Pending'),
(23,3,3,'Corrective Maintenance','2026-11-08','Completed'),
(24,4,3,'Equipment Inspection','2026-11-10','Completed'),
(41,5,3,'Preventive Maintenance','2026-11-05','Completed'),
(42,6,3,'Battery Inspection','2026-11-09','Completed'),
(43,5,3,'Corrective Maintenance','2026-11-11','Pending'),
(44,6,4,'Equipment Inspection','2026-11-13','Completed'),
(61,7,4,'Preventive Maintenance','2026-11-06','Completed'),
(62,8,4,'Battery Inspection','2026-11-10','Pending'),
(63,7,5,'Corrective Maintenance','2026-11-12','Completed'),
(64,8,5,'Equipment Inspection','2026-11-15','Completed'),
(81,9,5,'Preventive Maintenance','2026-11-08','Completed'),
(82,10,5,'Battery Inspection','2026-11-12','Completed'),
(83,9,5,'Corrective Maintenance','2026-11-14','Pending'),
(84,10,5,'Equipment Inspection','2026-11-16','Completed');


-- 7. INSERT POWER CONSUMPTION
-- 100 records, one for each site.
-- Total energy consumption = 14,950 kWh.

INSERT INTO power_consumption
(site_id, record_date, energy_consumption_kwh,
 grid_availability_hours, diesel_consumption_liters,
 battery_backup_hours)
VALUES
(1,'2026-11-01',127,13,8,3),
(2,'2026-11-01',134,14,11,4),
(3,'2026-11-01',141,15,14,5),
(4,'2026-11-01',148,16,17,6),
(5,'2026-11-01',155,17,20,7),
(6,'2026-11-01',162,18,7,8),
(7,'2026-11-01',169,19,10,2),
(8,'2026-11-01',176,20,13,3),
(9,'2026-11-01',123,21,16,4),
(10,'2026-11-01',130,22,19,5),
(11,'2026-11-01',137,23,6,6),
(12,'2026-11-01',144,24,9,7),
(13,'2026-11-01',151,12,12,8),
(14,'2026-11-01',158,13,15,2),
(15,'2026-11-01',165,14,18,3),
(16,'2026-11-01',172,15,5,4),
(17,'2026-11-01',179,16,8,5),
(18,'2026-11-01',126,17,11,6),
(19,'2026-11-01',133,18,14,7),
(20,'2026-11-01',140,19,17,8),
(21,'2026-11-01',147,20,20,2),
(22,'2026-11-01',154,21,7,3),
(23,'2026-11-01',161,22,10,4),
(24,'2026-11-01',168,23,13,5),
(25,'2026-11-01',175,24,16,6),
(26,'2026-11-01',122,12,19,7),
(27,'2026-11-01',129,13,6,8),
(28,'2026-11-01',136,14,9,2),
(29,'2026-11-01',143,15,12,3),
(30,'2026-11-01',150,16,15,4),
(31,'2026-11-01',157,17,18,5),
(32,'2026-11-01',164,18,5,6),
(33,'2026-11-01',171,19,8,7),
(34,'2026-11-01',178,20,11,8),
(35,'2026-11-01',125,21,14,2),
(36,'2026-11-01',132,22,17,3),
(37,'2026-11-01',139,23,20,4),
(38,'2026-11-01',146,24,7,5),
(39,'2026-11-01',153,12,10,6),
(40,'2026-11-01',160,13,13,7),
(41,'2026-11-01',167,14,16,8),
(42,'2026-11-01',174,15,19,2),
(43,'2026-11-01',121,16,6,3),
(44,'2026-11-01',128,17,9,4),
(45,'2026-11-01',135,18,12,5),
(46,'2026-11-01',142,19,15,6),
(47,'2026-11-01',149,20,18,7),
(48,'2026-11-01',156,21,5,8),
(49,'2026-11-01',163,22,8,2),
(50,'2026-11-01',170,23,11,3),
(51,'2026-11-01',177,24,14,4),
(52,'2026-11-01',124,12,17,5),
(53,'2026-11-01',131,13,20,6),
(54,'2026-11-01',138,14,7,7),
(55,'2026-11-01',145,15,10,8),
(56,'2026-11-01',152,16,13,2),
(57,'2026-11-01',159,17,16,3),
(58,'2026-11-01',166,18,19,4),
(59,'2026-11-01',173,19,6,5),
(60,'2026-11-01',120,20,9,6),
(61,'2026-11-01',127,21,12,7),
(62,'2026-11-01',134,22,15,8),
(63,'2026-11-01',141,23,18,2),
(64,'2026-11-01',148,24,5,3),
(65,'2026-11-01',155,12,8,4),
(66,'2026-11-01',162,13,11,5),
(67,'2026-11-01',169,14,14,6),
(68,'2026-11-01',176,15,17,7),
(69,'2026-11-01',123,16,20,8),
(70,'2026-11-01',130,17,7,2),
(71,'2026-11-01',137,18,10,3),
(72,'2026-11-01',144,19,13,4),
(73,'2026-11-01',151,20,16,5),
(74,'2026-11-01',158,21,19,6),
(75,'2026-11-01',165,22,6,7),
(76,'2026-11-01',172,23,9,8),
(77,'2026-11-01',179,24,12,2),
(78,'2026-11-01',126,12,15,3),
(79,'2026-11-01',133,13,18,4),
(80,'2026-11-01',140,14,5,5),
(81,'2026-11-01',147,15,8,6),
(82,'2026-11-01',154,16,11,7),
(83,'2026-11-01',161,17,14,8),
(84,'2026-11-01',168,18,17,2),
(85,'2026-11-01',175,19,20,3),
(86,'2026-11-01',122,20,7,4),
(87,'2026-11-01',129,21,10,5),
(88,'2026-11-01',136,22,13,6),
(89,'2026-11-01',143,23,16,7),
(90,'2026-11-01',150,24,19,8),
(91,'2026-11-01',157,12,6,2),
(92,'2026-11-01',164,13,9,3),
(93,'2026-11-01',171,14,12,4),
(94,'2026-11-01',178,15,15,5),
(95,'2026-11-01',125,16,18,6),
(96,'2026-11-01',132,17,5,7),
(97,'2026-11-01',139,18,8,8),
(98,'2026-11-01',146,19,11,2),
(99,'2026-11-01',153,20,14,3),
(100,'2026-11-01',160,21,17,4);


-- 8. INSERT SITE PERFORMANCE
-- 100 records, one for each site.
-- 20 sites have one fault; remaining sites have zero faults.
-- Downtime represents the 24-hour reporting period.

INSERT INTO site_performance
(site_id, report_date, uptime_percentage,
 downtime_hours, total_faults)
VALUES
(1,'2026-11-01',97.30,0.65,1),
(2,'2026-11-01',98.60,0.34,1),
(3,'2026-11-01',99.90,0.02,1),
(4,'2026-11-01',97.20,0.67,1),
(5,'2026-11-01',98.50,0.36,1),
(6,'2026-11-01',99.80,0.05,1),
(7,'2026-11-01',97.10,0.70,1),
(8,'2026-11-01',98.40,0.38,1),
(9,'2026-11-01',99.70,0.07,1),
(10,'2026-11-01',97.00,0.72,1),
(11,'2026-11-01',98.30,0.41,0),
(12,'2026-11-01',99.60,0.10,0),
(13,'2026-11-01',96.90,0.74,0),
(14,'2026-11-01',98.20,0.43,0),
(15,'2026-11-01',99.50,0.12,0),
(16,'2026-11-01',96.80,0.77,0),
(17,'2026-11-01',98.10,0.46,0),
(18,'2026-11-01',99.40,0.14,0),
(19,'2026-11-01',96.70,0.79,0),
(20,'2026-11-01',98.00,0.48,0),
(21,'2026-11-01',99.30,0.17,1),
(22,'2026-11-01',96.60,0.82,1),
(23,'2026-11-01',97.90,0.50,1),
(24,'2026-11-01',99.20,0.19,1),
(25,'2026-11-01',96.50,0.84,1),
(26,'2026-11-01',97.80,0.53,0),
(27,'2026-11-01',99.10,0.22,0),
(28,'2026-11-01',96.40,0.86,0),
(29,'2026-11-01',97.70,0.55,0),
(30,'2026-11-01',99.00,0.24,0),
(31,'2026-11-01',96.30,0.89,0),
(32,'2026-11-01',97.60,0.58,0),
(33,'2026-11-01',98.90,0.26,0),
(34,'2026-11-01',96.20,0.91,0),
(35,'2026-11-01',97.50,0.60,0),
(36,'2026-11-01',98.80,0.29,0),
(37,'2026-11-01',96.10,0.94,0),
(38,'2026-11-01',97.40,0.62,0),
(39,'2026-11-01',98.70,0.31,0),
(40,'2026-11-01',96.00,0.96,0),
(41,'2026-11-01',97.30,0.65,1),
(42,'2026-11-01',98.60,0.34,1),
(43,'2026-11-01',99.90,0.02,1),
(44,'2026-11-01',97.20,0.67,1),
(45,'2026-11-01',98.50,0.36,1),
(46,'2026-11-01',99.80,0.05,0),
(47,'2026-11-01',97.10,0.70,0),
(48,'2026-11-01',98.40,0.38,0),
(49,'2026-11-01',99.70,0.07,0),
(50,'2026-11-01',97.00,0.72,0),
(51,'2026-11-01',98.30,0.41,0),
(52,'2026-11-01',99.60,0.10,0),
(53,'2026-11-01',96.90,0.74,0),
(54,'2026-11-01',98.20,0.43,0),
(55,'2026-11-01',99.50,0.12,0),
(56,'2026-11-01',96.80,0.77,0),
(57,'2026-11-01',98.10,0.46,0),
(58,'2026-11-01',99.40,0.14,0),
(59,'2026-11-01',96.70,0.79,0),
(60,'2026-11-01',98.00,0.48,0),
(61,'2026-11-01',99.30,0.17,0),
(62,'2026-11-01',96.60,0.82,0),
(63,'2026-11-01',97.90,0.50,0),
(64,'2026-11-01',99.20,0.19,0),
(65,'2026-11-01',96.50,0.84,0),
(66,'2026-11-01',97.80,0.53,0),
(67,'2026-11-01',99.10,0.22,0),
(68,'2026-11-01',96.40,0.86,0),
(69,'2026-11-01',97.70,0.55,0),
(70,'2026-11-01',99.00,0.24,0),
(71,'2026-11-01',96.30,0.89,0),
(72,'2026-11-01',97.60,0.58,0),
(73,'2026-11-01',98.90,0.26,0),
(74,'2026-11-01',96.20,0.91,0),
(75,'2026-11-01',97.50,0.60,0),
(76,'2026-11-01',98.80,0.29,0),
(77,'2026-11-01',96.10,0.94,0),
(78,'2026-11-01',97.40,0.62,0),
(79,'2026-11-01',98.70,0.31,0),
(80,'2026-11-01',96.00,0.96,0),
(81,'2026-11-01',97.30,0.65,0),
(82,'2026-11-01',98.60,0.34,0),
(83,'2026-11-01',99.90,0.02,0),
(84,'2026-11-01',97.20,0.67,0),
(85,'2026-11-01',98.50,0.36,0),
(86,'2026-11-01',99.80,0.05,0),
(87,'2026-11-01',97.10,0.70,0),
(88,'2026-11-01',98.40,0.38,0),
(89,'2026-11-01',99.70,0.07,0),
(90,'2026-11-01',97.00,0.72,0),
(91,'2026-11-01',98.30,0.41,0),
(92,'2026-11-01',99.60,0.10,0),
(93,'2026-11-01',96.90,0.74,0),
(94,'2026-11-01',98.20,0.43,0),
(95,'2026-11-01',99.50,0.12,0),
(96,'2026-11-01',96.80,0.77,0),
(97,'2026-11-01',98.10,0.46,0),
(98,'2026-11-01',99.40,0.14,0),
(99,'2026-11-01',96.70,0.79,0),
(100,'2026-11-01',98.00,0.48,0);


-- 9. DATA VALIDATION

SELECT COUNT(*) AS total_clusters FROM clusters;
SELECT COUNT(*) AS total_sites FROM sites;
SELECT COUNT(*) AS total_technicians FROM technicians;
SELECT COUNT(*) AS total_vendors FROM vendors;
SELECT COUNT(*) AS total_faults FROM faults;
SELECT COUNT(*) AS total_maintenance FROM maintenance;
SELECT COUNT(*) AS total_power_records FROM power_consumption;
SELECT COUNT(*) AS total_performance_records FROM site_performance;

-- Power consumption total
SELECT SUM(energy_consumption_kwh) AS total_energy_consumption
FROM power_consumption;

-- Average uptime and total downtime
SELECT
    ROUND(AVG(uptime_percentage),2) AS average_uptime,
    ROUND(SUM(downtime_hours),2) AS total_downtime
FROM site_performance;

-- Faults by vendor
SELECT vendor_id, COUNT(*) AS total_faults
FROM faults
GROUP BY vendor_id;

-- Maintenance by vendor
SELECT vendor_id, COUNT(*) AS total_maintenance
FROM maintenance
GROUP BY vendor_id;

-- Fault consistency check
SELECT
    s.site_id,
    s.total_faults,
    COUNT(f.fault_id) AS actual_faults
FROM site_performance s
LEFT JOIN faults f ON s.site_id = f.site_id
GROUP BY s.site_id, s.total_faults
HAVING s.total_faults <> COUNT(f.fault_id);

