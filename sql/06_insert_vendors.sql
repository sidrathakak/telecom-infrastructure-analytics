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
