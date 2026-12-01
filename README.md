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




