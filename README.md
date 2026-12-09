# Telecom Infrastructure Operations Analytics

## Project Overview

This project analyzes fictional telecom infrastructure operational data using **MySQL and Power BI**.

The objective is to demonstrate how relational databases, SQL analysis, data modeling, and business intelligence dashboards can be used to monitor telecom network operations and support operational decision-making.

The project covers site operations, clusters, technicians, vendors, faults, maintenance activities, power consumption, and site performance.

**Note:** All data used in this project is synthetic and created for learning and portfolio purposes.

## Tools & Technologies

- **MYSQL 8.0+:** Database creation, table management, SQL queries, joins, and data validation.
- **Power BI Desktop:** Data modeling, DAX measures, and interactive dashboards.
- **Power Query:** Data inspection and transformation.
- **DAX:** KPI calculations and business metrics.
- **GitHub:** Project version control and documentation.

## Database Structure

The database contains eight relational tables:

| Table | Description | Records |
|---|---|---:|
| `clusters` | Telecom operational clusters | 5 |
| `sites` | Telecom infrastructure sites | 100 |
| `technicians` | Technician information | 10 |
| `vendors` | Service provider information | 5 |
| `faults` | Recorded network faults | 20 |
| `maintenance` | Maintenance activities | 20 |
| `power_consumption` | Site-level power records | 100 |
| `site_performance` | Site performance records | 100 |
| **Total** | | **360** |

Each cluster contains 20 sites.

## SQL Analysis

SQL was used to create and manage the database, validate records, combine related tables, and answer operational business questions.

### Stage 1: Database and Table Creation

- Created the `MYDATA` database.
- Designed eight relational tables.
- Defined primary keys and foreign key constraints.
- Applied appropriate data types and uniqueness constraints.

### Stage 2: Data Insertion

- Inserted fictional cluster, site, technician, and vendor records.
- Generated fault and maintenance records.
- Added power-consumption and site-performance records.
- Used consistent IDs to maintain relationships between tables.

### Stage 3: Data Validation

- Verified expected row counts.
- Checked cluster-wise site distribution.
- Validated fault and maintenance records.
- Checked vendor allocations and relationships.
- Compared database results with Power BI metrics.

### Stage 4: SQL Analysis – JOINs

JOIN operations were used to combine related tables and answer questions such as:

1. Display sites with their corresponding cluster information.
2. Identify clusters without assigned sites.
3. Identify sites without recorded fault records.
4. Display fault details with site and technician information.
5. Display maintenance records with site and vendor information.
6. Analyse technician workloads using recorded fault assignments.

**SQL concepts applied:**
- INNER JOIN
- LEFT JOIN
- Multiple-table JOINs
- Table aliases
- IS NULL filtering
- GROUP BY
- Aggregate functions

### Stage 5: Advanced SQL Analysis

Advanced SQL techniques were used to perform deeper operational analysis.

**Business questions addressed:**
- Classify sites based on operational status.
- Analyse fault reporting dates.
- Combine related site, fault, and maintenance records.
- Identify sites with above-average downtime.
- Calculate average downtime across clusters.
- Rank sites based on downtime within clusters.
- Create reusable reports using views.

**SQL concepts applied:**
- CASE statements
- Date functions
- UNION and UNION ALL
- Subqueries
- Common Table Expressions (CTEs)
- Window functions
- Views

### Stage 6: Business Analysis Using SQL

SQL aggregation and multi-table analysis were used to investigate:

- Cluster-wise site distribution.
- Fault severity and resolution status.
- Technician workload.
- Vendor-wise fault distribution.
- Maintenance activity and status.
- Site uptime and downtime.
- Power and diesel consumption.

Vendor allocations were revised to provide a more varied synthetic distribution for analytical practice. These allocations do not represent actual vendor performance.

### Stage 7: Detailed Business Analysis Report

A consolidated business analysis report was prepared to document operational findings, potential areas for investigation, recommendations, and dataset limitations.

## Power BI Dashboard

The MySQL database was connected to Power BI Desktop using the MySQL data connector. Data was imported and inspected using Power Query before building the data model and report.

The Power BI report contains four pages.

### Page 1: Network Operations Overview

Key performance indicators include:

- Total Sites
- Total Faults
- Total Maintenance
- Average Uptime
- Total Downtime
- Total Power Consumption
- Technician Count
- Manager Count

### Page 2: Fault & Maintenance Analysis

Visuals include:

- Faults by Cluster
- Faults by Vendor
- Maintenance by Technician
- Faults by Severity
- Maintenance by Status

### Page 3: Power & Energy Analysis

Visuals include:

- Power Consumption by Cluster
- Top 10 Sites by Power Consumption
- Average Power Consumption by Cluster

### Page 4: Site Performance Analysis

Visuals include:

- Average Uptime by Cluster
- Downtime by Cluster
- Lowest 10 Sites by Uptime

## Data Model

The Power BI model connects the operational tables through primary and foreign key relationships.

The model uses single-direction filtering and avoids direct relationships between the `faults` and `maintenance` fact tables.

The relationship between `clusters` and `technicians` is intentionally inactive to avoid ambiguous filter paths.

A model-view screenshot is included in the screenshots folder.

## Key Power BI Metrics

| Metric | Validated result |
|---|---:|
| Total Sites | 100 |
| Total Faults | 20 |
| Total Maintenance | 20 |
| Average Uptime | Approximately 98% |
| Total Downtime | 47.76 hours |
| Total Power Consumption | Approximately 14,950 kWh |
| Technician Count | 10 |
| Manager Count | 5 |

## Data Limitations

- The dataset is synthetic and does not represent an actual telecom operator.
- Site performance currently represents one reporting date: November 1, 2026.
- The report therefore provides snapshot analysis rather than historical performance trends.
- Fault and maintenance records cover 20 records each, not all 100 sites.
- Vendor and technician allocations are synthetic and should not be interpreted as real-world performance rankings.
- Power-consumption records are synthetic and should not be treated as actual energy measurements.

## Repository Structure

```text
telecom-infrastructure-analytics/
│
├── sql/
│   ├── 01_create_tables.sql
│   ├── 02_insert_data.sql
│   ├── 03_data_validation.sql
│   ├── 04_joins.sql
│   └── 05_advanced_sql.sql
│
├── powerbi/
│   └── Telecom_Infrastructure_Analytics.pbix
│
├── screenshots/
│   ├── 01_Network_Operations_Overview.png
│   ├── 02_Fault_Maintenance_Analysis.png
│   ├── 03_Power_Energy_Analysis.png
│   ├── 04_Site_Performance_Analysis.png
│   └── 05_Data_Model_Relationships.png
│
└── README.md
```

## Project Objective

This project demonstrates practical skills in:

- Relational database design
- MySQL and SQL querying
- Data validation
- Multi-table JOINs
- Advanced SQL techniques
- Power Query transformations
- Power BI data modeling
- DAX measures and KPI development
- Business analysis and data visualization

