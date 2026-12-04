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

1. clusters
2. sites
3. technicians
4. vendors
5. faults
6. maintenance
7. power_consumption
8. site_performance

## Tools Used

- MySQL 8.4
- DB Fiddle
- GitHub

- ## SQL Analysis – JOINs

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

Screenshots of the JOIN analysis results are available in the [`screenshots/joins`](screenshots/joins/) folder.


## SQL Analysis – Advanced SQL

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

- 90 sites were operational, while 10 required maintenance.
- Cluster Epsilon recorded the highest average downtime at 13.25 hours.
- Site-045 recorded the highest downtime at 28.8 hours.
- Site-044 recorded the lowest downtime at 0.72 hours.

*Note: Findings are based on the fictional dataset and the 25 available site-performance records.*

### SQL File

The complete queries are available in [`05_advanced_sql.sql`](sql/05_advanced_sql.sql).

### Screenshots

Screenshots of the advanced SQL analysis are available in the [`advanced_sql_screenshots`](advanced_sql_screenshots/) folder.




