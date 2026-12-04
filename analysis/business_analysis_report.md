# Telecom Infrastructure Operations — Business Analysis Report

## 1. Project Overview

This project analyses a fictional telecom infrastructure operations database containing information about sites, clusters, technicians, vendors, faults, maintenance activities, power consumption and site performance.

The objective is to use SQL to examine operational performance, identify patterns and develop data-driven business recommendations.

## 2. Dataset Overview

| Metric | Count |
|---|---:|
| Total clusters | 5 |
| Total sites | 100 |
| Active sites | 90 |
| Sites under maintenance | 10 |
| Technicians | 10 |
| Vendors | 5 |
| Recorded fault records | 20 |
| Maintenance records | 20 |
| Power consumption records | 20 |
| Site performance records | 25 |

## 3. Analysis Scope

The analysis covers the following operational areas:

- Site operational status
- Fault severity and distribution
- Technician workload
- Vendor fault associations
- Maintenance activity and completion status
- Site uptime and downtime
- Diesel consumption
- Cluster-level operational performance

- ## 4. Key Business Findings

### 4.1 Site Operational Status
- The database contains 100 sites.
- 90 sites are active, representing 90% of the total.
- 10 sites are under maintenance, representing 10%.

### 4.2 Fault Severity
- 20 fault records were analysed.
- High-severity faults: 8 (40%).
- Medium-severity faults: 7 (35%).
- Low-severity faults: 5 (25%).
- High-severity faults represent the largest category.

### 4.3 Technician Workload
- Four technicians have 3 recorded fault assignments each.
- Four technicians have 2 each.
- Two technicians have no recorded fault assignments.
- The distribution indicates differences in recorded fault assignments.

### 4.4 Vendor Fault Associations
- Each of the five vendors is associated with 4 fault records.
- The distribution is equal across all vendors.
- Fault counts alone cannot establish vendor service quality.

### 4.5 Maintenance Activities
- 20 maintenance activities were recorded.
- Four maintenance categories contain 5 activities each.
- 15 activities are completed (75%).
- 5 activities are pending (25%).

### 4.6 Site Uptime
- Site-045 has the lowest recorded uptime at 96%.
- Its recorded downtime is 28.8 hours.
- It should be prioritised for further investigation.

### 4.7 Cluster-wise Fault Distribution
- Cluster Alpha has 10 recorded faults.
- Cluster Beta has 5.
- Cluster Gamma has 5.
- No fault records are available for Clusters Delta and Epsilon.

### 4.8 Diesel Consumption
- Site-023 has the highest recorded diesel consumption at 20 litres.
- Diesel consumption should be assessed alongside grid availability and battery backup.

### 4.9 Average Uptime by Cluster
- Cluster Alpha: 98.41%.
- Cluster Beta: 98.28%.
- Cluster Delta: 98.28%.
- Cluster Gamma: 98.26%.
- Cluster Epsilon: 98.16%.
- Cluster Alpha has the highest recorded average uptime.
