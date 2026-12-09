-- ============================================================
-- TELECOM INFRASTRUCTURE OPERATIONS ANALYTICS
-- FILE: 01_create_tables.sql
-- TARGET: MySQL 8.0+ (compatible with MySQL 9)
-- ============================================================

CREATE DATABASE IF NOT EXISTS MYDATA;
USE MYDATA;

-- Drop child tables before parent tables.
DROP TABLE IF EXISTS site_performance;
DROP TABLE IF EXISTS power_consumption;
DROP TABLE IF EXISTS maintenance;
DROP TABLE IF EXISTS faults;
DROP TABLE IF EXISTS technicians;
DROP TABLE IF EXISTS vendors;
DROP TABLE IF EXISTS sites;
DROP TABLE IF EXISTS clusters;

-- 1. CLUSTERS
CREATE TABLE clusters (
    cluster_id INT AUTO_INCREMENT PRIMARY KEY,
    cluster_name VARCHAR(50) NOT NULL UNIQUE,
    region VARCHAR(50) NOT NULL,
    cluster_manager VARCHAR(50) NOT NULL
);

-- 2. SITES
CREATE TABLE sites (
    site_id INT AUTO_INCREMENT PRIMARY KEY,
    site_code VARCHAR(30) NOT NULL UNIQUE,
    cluster_id INT NOT NULL,
    zone VARCHAR(50),
    site_type VARCHAR(30),
    operational_status VARCHAR(30),
    installation_date DATE,
    FOREIGN KEY (cluster_id) REFERENCES clusters(cluster_id)
);

-- 3. TECHNICIANS
CREATE TABLE technicians (
    technician_id INT AUTO_INCREMENT PRIMARY KEY,
    technician_code VARCHAR(30) NOT NULL UNIQUE,
    cluster_id INT NOT NULL,
    specialization VARCHAR(50),
    availability_status VARCHAR(30),
    FOREIGN KEY (cluster_id) REFERENCES clusters(cluster_id)
);

-- 4. VENDORS
CREATE TABLE vendors (
    vendor_id INT AUTO_INCREMENT PRIMARY KEY,
    vendor_code VARCHAR(30) NOT NULL UNIQUE,
    service_category VARCHAR(50),
    contract_status VARCHAR(30)
);

-- 5. FAULTS
CREATE TABLE faults (
    fault_id INT AUTO_INCREMENT PRIMARY KEY,
    site_id INT NOT NULL,
    technician_id INT,
    vendor_id INT,
    fault_type VARCHAR(50),
    severity VARCHAR(20),
    reported_date DATETIME,
    resolution_status VARCHAR(30),
    FOREIGN KEY (site_id) REFERENCES sites(site_id),
    FOREIGN KEY (technician_id) REFERENCES technicians(technician_id),
    FOREIGN KEY (vendor_id) REFERENCES vendors(vendor_id)
);

-- 6. MAINTENANCE
CREATE TABLE maintenance (
    maintenance_id INT AUTO_INCREMENT PRIMARY KEY,
    site_id INT NOT NULL,
    technician_id INT,
    vendor_id INT,
    maintenance_type VARCHAR(50),
    maintenance_date DATE,
    maintenance_status VARCHAR(30),
    FOREIGN KEY (site_id) REFERENCES sites(site_id),
    FOREIGN KEY (technician_id) REFERENCES technicians(technician_id),
    FOREIGN KEY (vendor_id) REFERENCES vendors(vendor_id)
);

-- 7. POWER CONSUMPTION
CREATE TABLE power_consumption (
    consumption_id INT AUTO_INCREMENT PRIMARY KEY,
    site_id INT NOT NULL,
    record_date DATE NOT NULL,
    energy_consumption_kwh DECIMAL(10,2),
    grid_availability_hours DECIMAL(5,2),
    diesel_consumption_liters DECIMAL(10,2),
    battery_backup_hours DECIMAL(5,2),
    UNIQUE (site_id, record_date),
    FOREIGN KEY (site_id) REFERENCES sites(site_id)
);

-- 8. SITE PERFORMANCE
CREATE TABLE site_performance (
    performance_id INT AUTO_INCREMENT PRIMARY KEY,
    site_id INT NOT NULL,
    report_date DATE NOT NULL,
    uptime_percentage DECIMAL(5,2),
    downtime_hours DECIMAL(6,2),
    total_faults INT DEFAULT 0,
    UNIQUE (site_id, report_date),
    FOREIGN KEY (site_id) REFERENCES sites(site_id)
);
