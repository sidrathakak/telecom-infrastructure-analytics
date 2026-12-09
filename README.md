# Telecom Infrastructure Operations Analytics

## Project Overview

This project analyzes synthetic telecom infrastructure data using **MySQL 9 and Power BI Desktop**. It demonstrates an end-to-end data analytics workflow, covering relational database design, SQL querying, data validation, business analysis, data modeling, DAX calculations, and interactive reporting.

The project focuses on operational questions such as:

- How are telecom sites distributed across clusters?
- Which clusters have the highest number of reported faults?
- What is the distribution of fault severity?
- How is work distributed among technicians and vendors?
- Which sites have the lowest uptime?
- How does power and diesel consumption vary across sites and clusters?

**All records are synthetic and created for educational and portfolio demonstration purposes. They do not represent a real telecom operator.**

## Tools and Technologies

| Technology | Purpose |
|---|---|
| MySQL 9 | Database creation, SQL queries, joins, and validation |
| Power BI Desktop | Data modeling and interactive reporting |
| Power Query | Data inspection and transformation |
| DAX | Measures and KPI calculations |
| GitHub | Version control and project documentation |

## Database Overview

The project uses a MySQL database named `MYDATA`, containing eight relational tables.

| Table | Description | Records |
|---|---|---:|
| `clusters` | Cluster and manager information | 5 |
| `sites` | Telecom site information | 100 |
| `technicians` | Technician information | 10 |
| `vendors` | Vendor and service-category information | 5 |
| `faults` | Recorded site faults | 20 |
| `maintenance` | Maintenance activities | 20 |
| `power_consumption` | Energy and backup-power records | 100 |
| `site_performance` | Uptime, downtime, and fault totals | 100 |
| **Total** | | **360** |

Each cluster contains 20 sites.

The power-consumption and site-performance tables contain one record per site for the reporting date of **November 1, 2026**.

## SQL Development

The SQL work is organized into six stages.

### Stage 1: Database and Table Creation

- Created the `MYDATA` database.
- Designed eight relational tables.
- Defined primary keys and foreign keys.
- Applied unique constraints and appropriate data types.
- Established relationships between operational entities.

### Stage 2: Data Insertion

- Inserted five clusters, 100 sites, 10 technicians, and five vendors.
- Inserted 20 fault records and 20 maintenance records.
- Inserted 100 power-consumption records.
- Inserted 100 site-performance records.
- Used consistent foreign-key values to maintain referential integrity.

### Stage 3: Data Validation

Validation queries were used to check:

- Expected record counts across all eight tables.
- Site distribution across clusters.
- Vendor-wise fault and maintenance allocations.
- Recorded fault counts against actual site fault records.
- Data consistency and key aggregate values.

### Stage 4: SQL Analysis Using JOINs

Queries combine related tables to answer questions such as:

- Which sites belong to each cluster?
- Are there clusters without assigned sites?
- Which sites have no recorded faults?
- What are the fault details, associated sites, and assigned technicians?
- Which vendors are associated with maintenance records?
- How many faults are assigned to each technician?

**Concepts used:** `INNER JOIN`, `LEFT JOIN`, multi-table joins, aliases, `GROUP BY`, aggregate functions, and `IS NULL`.

### Stage 5: Advanced SQL Analysis

Advanced SQL queries cover:

- Site classification using `CASE`.
- Daily and monthly fault analysis.
- Combining datasets using `UNION` and `UNION ALL`.
- Subqueries for above-average downtime.
- Common Table Expressions (CTEs).
- Ranking sites using window functions.
- Creating reusable reports using SQL views.

**Concepts used:** CASE statements, date functions, UNION, subqueries, CTEs, window functions, and views.

### Stage 6: Business Analysis Using SQL

The business analysis queries examine:

- Cluster-wise operational status.
- Fault severity distribution.
- Technician workload.
- Vendor-wise fault workload.
- Maintenance activity categories.
- Lowest-uptime sites.
- Cluster-wise fault distribution.
- Maintenance status.
- Top sites by diesel consumption.
- Average uptime by cluster.

These queries demonstrate how SQL can convert relational data into operational insights.

Vendor and technician allocations are synthetic. Their counts represent assigned workloads, not actual employee or vendor performance.

## Power BI Development

The MySQL database was connected to Power BI Desktop using the MySQL connector.

The imported tables were inspected in Power Query before creating relationships, DAX measures, and report visualizations.

### Report Page 1: Network Operations Overview

Provides a high-level overview of telecom infrastructure operations through KPI cards.

Key measures include:

- Total Sites
- Total Faults
- Total Maintenance
- Average Uptime
- Total Downtime
- Total Power Consumption

### Report Page 2: Fault and Maintenance Analysis

Visualizes fault distribution and maintenance activity.

Visuals include:

- Faults by Cluster
- Faults by Vendor
- Maintenance by Technician
- Faults by Severity
- Maintenance by Status

### Report Page 3: Power and Energy Analysis

Examines energy consumption across the telecom network.

Visuals include:

- Power Consumption by Cluster
- Top 10 Sites by Power Consumption
- Average Power Consumption by Cluster

### Report Page 4: Site Performance Analysis

Focuses on site reliability and operational performance.

Visuals include:

- Average Uptime by Cluster
- Downtime by Cluster
- Lowest 10 Sites by Uptime

## Data Modeling

The Power BI data model connects the eight tables through primary-key and foreign-key relationships.

Key modeling decisions:

- One-to-many relationships are used where appropriate.
- Single-direction cross-filtering is applied.
- No direct relationship is created between the `faults` and `maintenance` tables.
- The relationship between `clusters` and `technicians` is intentionally inactive to avoid ambiguous filter paths.

## Key DAX Measures

The report uses DAX measures to calculate operational metrics.

Examples include:

```dax
Total Sites =
DISTINCTCOUNT(sites[site_id])

Total Faults =
COUNTROWS(faults)

Total Maintenance =
COUNTROWS(maintenance)

Average Uptime % =
AVERAGE(site_performance[uptime_percentage])

Total Downtime (Hours) =
SUM(site_performance[downtime_hours])

Total Power Consumption =
SUM(power_consumption[energy_consumption_kwh])

Fault Affected Sites =
DISTINCTCOUNT(faults[site_id])

Average Downtime per Site =
DIVIDE(
    [Total Downtime (Hours)],
    [Total Sites]
)
```

## Data Limitations

The following limitations should be considered when interpreting the results:

1. **Synthetic dataset:** All records are simulated and do not represent actual telecom infrastructure operations.

2. **Limited reporting period:** Fault records span November 1–20, 2026, whereas power-consumption and site-performance records represent a single reporting date, November 1, 2026.

3. **Snapshot-based performance:** A single-date performance record per site cannot establish long-term uptime or downtime trends.

4. **Limited event history:** The dataset contains 20 fault records and 20 maintenance records, not a complete operational history.

5. **Synthetic allocations:** Technician and vendor assignments are generated for analytical practice and should not be interpreted as real-world performance rankings.

6. **Simulated energy data:** Power and diesel consumption figures are illustrative rather than measurements from actual telecom sites.

## Repository Structure

```text
telecom-infrastructure-analytics/
│
├── sql/
│   ├── 01_create_tables.sql
│   ├── 02_insert_data.sql
│   ├── 03_data_validation.sql
│   ├── 04_joins.sql
│   ├── 05_advanced_sql.sql
│   └── 06_business_analysis.sql
│
├── analysis/
│
├── data/
│
├── powerbi/
│   └── Telecom_Infrastructure_Analytics.pbix
│
├── screenshots/
│   ├── 01_Network_Operations_Overview.png
│   ├── 02_Fault_Maintenance_Analysis.png
│   ├── 03_Power_Energy_Analysis.png
│   └── 04_Site_Performance_Analysis.png
│
└── README.md
```

## How to Reproduce the Project

1. Install MySQL and open MySQL Workbench or another compatible MySQL client.
2. Execute `01_create_tables.sql` to create the database tables.
3. Execute `02_insert_data.sql` to populate the tables.
4. Run `03_data_validation.sql` to verify the inserted data.
5. Execute the JOIN, Advanced SQL, and Business Analysis scripts.
6. Open Power BI Desktop.
7. Connect to the MySQL database named `MYDATA`.
8. Import the required tables and configure the data model.
9. Create the DAX measures and report visualizations.

**Important:** The table-creation script drops and recreates existing project tables. Running it again will delete the current project data. Back up any data you need before executing it.

## Skills Demonstrated

- Relational database design
- MySQL database management
- SQL querying and data validation
- Joins and aggregate functions
- Subqueries and CTEs
- Window functions and views
- Power Query transformations
- Power BI data modeling
- DAX calculations and KPI development
- Business analysis
- Data visualization and reporting

---

**Project:** Telecom Infrastructure Operations Analytics  
**Database:** MySQL 9  
**BI Tool:** Power BI Desktop  
**Dataset:** Synthetic telecom infrastructure data

