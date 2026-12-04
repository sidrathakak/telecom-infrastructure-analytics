# Telecom Infrastructure Operations Analytics

## Project Overview

This project focuses on analysing telecom infrastructure operations using SQL.

The database contains fictional telecom operational data, including sites, clusters, technicians, vendors, faults, maintenance activities, power consumption and site performance.

## Project Objectives

- Analyse telecom site operations.
- Monitor fault records and resolution status.
- Evaluate technician workloads.
- Analyse maintenance activities.
- Examine power consumption and site performance.

## Database Structure

The project consists of eight tables:

1. `clusters`
2. `sites`
3. `technicians`
4. `vendors`
5. `faults`
6. `maintenance`
7. `power_consumption`
8. `site_performance`

## Tools Used

- MySQL 8.4
- DB Fiddle
- GitHub

## Stage 4: SQL Analysis – JOINs

JOIN operations were used to combine related tables and analyse telecom infrastructure operations.

### Business Questions Addressed

1. Display sites with their corresponding cluster information.
2. Identify clusters without assigned sites.
3. Identify sites without recorded fault records.
4. Display fault details with site and technician information.
5. Display maintenance records with site and vendor information.
6. Analyse technician workloads by counting assigned fault records.

### SQL Concepts Applied

- INNER JOIN
- LEFT JOIN
- Multiple-table JOINs
- Table aliases
- IS NULL filtering
- GROUP BY
- Aggregate functions (COUNT)

### SQL File

The complete queries are available in [`04_joins.sql`](sql/04_joins.sql).

### Screenshots

Screenshots of the JOIN analysis results are available in the [JOIN Screenshots](screenshots/joins/) folder.

## Stage 5: SQL Analysis – Advanced SQL

Advanced SQL techniques were implemented to perform deeper analysis of telecom infrastructure operations.

### Business Questions Addressed

1. Classify sites based on their operational status.
2. Analyse daily and monthly fault reporting trends.
3. Combine site records from fault and maintenance tables.
4. Identify sites with above-average downtime.
5. Calculate average downtime across clusters.
6. Rank sites based on downtime within each cluster.
7. Create a reusable site performance report.

### SQL Concepts Applied

- CASE Statements
- Date Functions
- UNION and UNION ALL
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions
- Views

### Key Findings

- 90 sites were operational, while 10 were under maintenance.
- Cluster Epsilon recorded the highest average downtime at 13.25 hours among the available performance records.
- Site-045 recorded the highest downtime at 28.8 hours.
- Site-044 recorded the lowest downtime at 0.72 hours.

*Note: Findings are based on the fictional dataset and the 25 available site-performance records.*

### SQL File

The complete queries are available in [`05_advanced_sql.sql`](sql/05_advanced_sql.sql).

### Screenshots

Screenshots of the advanced SQL analysis are available in the [Advanced SQL Screenshots](screenshots/advanced_sql_screenshots/) folder.

## Stage 6: Business Analysis Using SQL

### Objective

Analyse telecom infrastructure operations data to identify operational trends, fault patterns, maintenance activity, technician workload, vendor activity, site uptime and diesel consumption.

### Business Questions and Key Findings

1. **Cluster-wise Operational Analysis:** All five clusters contain 20 sites each, with 18 active and 2 under maintenance.
2. **Fault Severity Analysis:** High-severity faults account for 40% of the 20 recorded faults.
3. **Technician Workload Analysis:** Four technicians have 3 recorded faults each, four have 2 each, and two have no recorded fault assignments.
4. **Vendor Fault Analysis:** Each of the five vendors is associated with 4 recorded faults.
5. **Maintenance Activity Analysis:** The dataset contains 20 maintenance activities across four categories, with 5 activities per category.
6. **Site Uptime Analysis:** Site-045 has the lowest recorded uptime at 96%.
7. **Cluster-wise Fault Analysis:** Cluster Alpha accounts for 10 of the 20 recorded faults.
8. **Maintenance Status Analysis:** 15 activities are completed and 5 are pending.
9. **Diesel Consumption Analysis:** Site-023 has the highest recorded diesel consumption at 20 litres.
10. **Average Uptime by Cluster:** Cluster Alpha has the highest average uptime at 98.41%.

### Key Business Recommendations

- Prioritise investigation of high-severity faults and sites with lower uptime.
- Review technician workload distribution and fault assignments.
- Follow up on pending maintenance activities.
- Investigate diesel consumption alongside grid availability and battery backup.
- Examine Cluster Alpha's fault concentration and Cluster Epsilon's comparatively lower average uptime.

### SQL Concepts Applied

- Multi-table JOINs
- Aggregate functions: COUNT(), SUM(), AVG()
- GROUP BY and ORDER BY
- CASE statements
- Subqueries and CTEs
- Window functions
- Data interpretation and business recommendations

### Data Limitations

This project uses fictional data. Performance records are available for only 25 of the 100 sites, while power consumption, fault and maintenance records cover smaller subsets. Findings therefore describe the available records and should not be treated as complete operational measurements for all sites.

### Screenshots

See [Business Analysis Screenshots](screenshots/business_analysis_screenshots/) for selected SQL queries and their outputs.

## Stage 7: Detailed Business Analysis Report

A consolidated report covering the project's key findings, business recommendations, dataset overview and analytical limitations.

[View Detailed Business Analysis Report](analysis/business_analysis_report.md)
