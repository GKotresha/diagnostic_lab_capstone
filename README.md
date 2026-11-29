Diagnostic Lab Data Engineering Capstone Project
1. Project Overview

This project implements an end-to-end Data Engineering pipeline for a Diagnostic Lab using Databricks, Delta Lake, dbt Cloud, and Databricks Dashboards.

The solution covers:

Initial Data Load
Data Validation
Incremental Processing
Delta Merge
Reconciliation
Data Warehouse Modeling
dbt Integration
SCD Type 2 Tracking
Dashboard Reporting



2. Architecture
Plain Text
Source Files
│
▼
Bronze Layer
│
▼
Validation Layer
│
▼
Silver Layer
│
▼
Gold Layer
│
▼
KPIs & Dashboards

Schemas Used:

Plain Text
source
bronze
silver
gold
audit
rejected
snapshots
dbt_dev





3. Data Flow
Plain Text
CSV Files
↓
01_bronze_load
↓
02_validation
↓
03_silver_load
↓
04_gold_load
↓
05_reconciliation
↓
06_incremental_load
↓
dbt Snapshot
↓
Dashboard Reporting






4. Validation Rules

Implemented Rules:

NULL_TEST_ID
NULL_PATIENT_NAME
INVALID_AGE
NEGATIVE_TEST_CHARGE
NEGATIVE_DISCOUNT
NEGATIVE_INSURANCE_AMOUNT
INVALID_PAYMENT_MODE
INVALID_BOOKING_CHANNEL
INVALID_TEST_STATUS
FUTURE_TEST_DATE
DUPLICATE_TEST_ID

Rejected records stored in:

Plain Text
diagnostic_lab.rejected.lab_tests_rejected






5. Incremental Load Logic

Business Key:

Plain Text
test_id

Process:

Read Incremental File
Perform Validation
Identify New Records
Identify Updated Records
Delta MERGE into Silver
Refresh Gold Layer
Refresh KPI Tables
Update Audit Tables








6. Delta Merge

Implemented using Delta Lake MERGE.

Operations:

INSERT New Records
UPDATE Existing Records

Example:

SQL
MERGE INTO target_table t
USING source_table s
ON t.test_id = s.test_id
WHEN MATCHED THEN UPDATE SET *
WHEN NOT MATCHED THEN INSERT *






7. Reconciliation

Audit Table:

Plain Text
diagnostic_lab.audit.reconciliation_audit

Validation Performed:

Source Count
Target Count
Rejected Count
Load Status

Ensures complete data consistency.




8. dbt Integration

Implemented:

dbt Project Setup
dbt Source
dbt Staging Model
dbt Tests
dbt Documentation
dbt Lineage

Model:

Plain Text
diagnostic_lab.dbt_dev.stg_lab_tests







9. SCD2 Snapshot

Snapshot Table:

Plain Text
diagnostic_lab.snapshots.lab_tests_snapshot

Tracked Columns:

patient_name
patient_city
patient_state
doctor_name
doctor_specialization
lab_name
lab_city
test_name
test_status
test_charge
discount
insurance_covered_amount

Total Updated Records Tracked:

Plain Text
15 Records




10. Dashboard Layer

Dashboards Developed:

Dashboard 1

Initial Load Dashboard

Shows:

Revenue
Patients
Doctors
Tests
Performance KPIs
Dashboard 2

Final Dashboard

Shows:

Updated Business KPIs
Geography Analysis
Profitability Analysis
Revenue Trends
Dashboard 3

Incremental Impact Dashboard

Shows:

Initial vs Final Comparison
Revenue Growth
Patient Growth
Doctor Growth
Lab Growth
SCD2 Changes






11. Business Outcomes
Automated Data Pipeline
Improved Data Quality
Historical Change Tracking using SCD2
Automated Incremental Processing
Scalable Delta Lake Architecture
End-to-End Reporting Solution
12. Future Enhancements
Streaming Ingestion using Auto Loader
Real-Time Dashboards
CI/CD Deployment
Advanced Data Quality Monitoring
Alerting and Notifications
Predictive Analytics
