Student Name: NISE Mensah

Student ID: 20252IMA147

Group: C | Course: INSY 8311 – Database Development with PL/SQL

Instructor: Eric Maniraguha

# Vehicle Maintenance Tracking System

## About the Project
The Vehicle Maintenance Tracking System is a database project developed using Oracle Database and PL/SQL. It is designed to store vehicle information, track maintenance records and costs, and identify vehicles that require servicing.

## Objectives
- Store and manage vehicle information.
- Track vehicle maintenance history.
- Record maintenance and repair costs.
- Identify vehicles that require maintenance.

## Technologies Used
- Oracle Database
- Oracle SQL
- PL/SQL
- Oracle SQL Developer
- Oracle APEX

## Dataset
The project uses the Logistics Vehicle Maintenance History Dataset obtained from Kaggle.

## Implemented Innovation
Oracle APEX Interactive Maintenance Dashboard, connected to the project database through read-only views.

## Project Structure
-  Data/ – Dataset files.
-  docs/research/ – Research sources and research log.
-  docs/proposal/ – Project proposal.
-  docs/presentation/ – Project presentation.
-  database/ – SQL scripts and database implementation.

## Phase 1 – Business Process Modeling

### Selected Business Process
Vehicle Maintenance Request and Repair Process.

This process covers how vehicle faults are reported, reviewed, approved, repaired, and recorded in the system.

### Actors
- Vehicle Operators
- Maintenance Supervisors
- Maintenance Technicians
- Storekeepers
- Maintenance Information System

### Diagram Tool
Draw.io (diagrams.net)

### Published Business Process Diagram
[View Published Diagram](https://viewer.diagrams.net/?tags=%7B%7D&lightbox=1&viewer-ui=modern&highlight=0000ff&edit=_blank&layers=1&nav=1&title=business_process_diagram.drawio&dark=auto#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)

### Phase 1 Documents
- [Business Process Diagram (PDF)](docs/business_process/business_process_diagram.drawio.pdf)
- [Business Process Explanation (PDF)](docs/business_process/Business%20Process%20Explanation.pdf)

## Phase 2 – Data Sourcing and Normalization

### Dataset Information
-   Dataset: Logistics Vehicle Maintenance History Dataset
-   Source: [Kaggle – Logistics Vehicle Maintenance History Dataset](https://www.kaggle.com/datasets/datasetengineer/logistics-vehicle-maintenance-history-dataset)
-   Licence:   [CC0 1.0 Universal](https://creativecommons.org/publicdomain/zero/1.0/)
-   Records:   92,000
-   Columns:   27

### Data Quality Assessment
The original dataset was inspected for missing values, duplicate records, and data inconsistencies. No missing cells or exact duplicate records were found. Some data quality issues were identified and documented for consideration during the implementation phase.

### Database Design
The dataset was analyzed and structured into 11 related entities to support the Vehicle Maintenance Tracking System.

Normalization was documented from Unnormalized Form (UNF) through First Normal Form (1NF), Second Normal Form (2NF), and Third Normal Form (3NF).

### Phase 2 Documents
- [Dataset Card](Data/dataset_card.md)
- [Normalization Report](docs/design/normalization.md)
- [Entity Relationship Diagram (ERD)](docs/design/erd.png)
- [ERD Source File](docs/design/erd_source.dot)
- [Data Dictionary](docs/design/data_dictionary.md)

### Data Storage
The original CSV dataset is preserved in the `Data/` directory without modification. The data quality findings and proposed database structure are documented separately.

## Phase 3 – Database (PDB) Creation and Configuration

### Overview
Phase III focused on creating and configuring an Oracle Pluggable Database (PDB) for the Vehicle Maintenance Tracking System using Oracle Database 21c XE.

### Database Configuration

-  PDB Name: `C_20252IMA147_NISE_VEHMAINT_DB`
-  Administrator: `NISE_ADMIN`
-  Database: Oracle Database 21c XE
-  Default Tablespace: `VEHMAINT_DATA`
-  Temporary Tablespace: `VEHMAINT_TEMP`
-  Index Tablespace: `VEHMAINT_IDX`
-  Archive Logging: Enabled (ARCHIVELOG)
-  HTTPS Port: `5547`

### Tablespaces

| Tablespace | Initial Size | Autoextend | Maximum Size |
|---|---:|---|---:|
| VEHMAINT_DATA | 100 MB | Yes | 1 GB |
| VEHMAINT_IDX | 50 MB | Yes | 500 MB |
| VEHMAINT_TEMP | 50 MB | Yes | 500 MB |

All tablespaces use a 10 MB autoextend increment.

### SQL Scripts

The database setup scripts are located in `database/setup/`:

1. `01_create_pdb.sql` – Creates and opens the project PDB.
2. `02_create_user.sql` – Creates the PDB administrator and grants privileges.
3. `03_tablespaces.sql` – Creates and configures the tablespaces.
4. `04_archive_log.sql` – Documents ARCHIVELOG configuration and recovery area settings.
5. `05_verify.sql` – Contains verification queries for the database configuration.

### Evidence and Screenshots

Screenshots documenting the Phase III configuration are stored in `screenshots/`, including:

- Enterprise Manager dashboard.
- PDB status verification.
- Administrator connection verification.
- Default and temporary tablespace verification.
- Tablespace size and autoextend verification.
- ARCHIVELOG mode verification.
- HTTPS port verification.

### Result

The project PDB was successfully created and configured. The administrator account, tablespaces, ARCHIVELOG mode, and HTTPS port were verified using SQL queries and Enterprise Manager.

## Phase 4 – Tables and Data Loading

Phase 4 focused on implementing the physical database design, enforcing data integrity, creating indexes and views, and loading the vehicle maintenance dataset into Oracle.

### Implementation Results

- 11 normalized tables created.
- 89 constraints enabled and validated.
- 28 indexes created.
- 3 database views implemented.
- 92,000 source records imported and cleaned.
- 368,022 records loaded across the normalized tables.
- Zero duplicate vehicle IDs.
- Zero orphan records.
- 70,655 vehicles identified as requiring maintenance.

### Deliverables

- Updated ERD and data dictionary.
- Table creation and constraint scripts.
- Index and view creation scripts.
- Data staging, cleaning and loading scripts.
- Constraint and referential integrity tests.
- Validation and reporting queries.
- Database execution evidence.

All database implementation and data validation tests were executed successfully.

## Phase 5 – PL/SQL Development

Phase 5 focused on implementing business logic, automation,
analytical queries, exception handling and transaction management.

### Procedures
- Update maintenance status.
- Update maintenance cost.
- Adjust maintenance cost.

### Functions
- Retrieve vehicle maintenance cost.
- Check whether a vehicle is overloaded.
- Calculate days since last maintenance.

### Package
The vehicle maintenance package implements individual and bulk
maintenance status updates using a private validation procedure,
an explicit cursor, BULK COLLECT and FORALL.

### Window Functions
- DENSE_RANK: Rank vehicles by maintenance cost.
- LAG: Compare consecutive maintenance costs.
- SUM OVER: Calculate cumulative maintenance costs.

### Testing and Verification
- All 8 PL/SQL objects compiled successfully.
- Zero compilation errors.
- Normal, boundary and invalid input tests passed.
- Bulk processing successfully updated 137 records during testing.
- COMMIT, ROLLBACK and SAVEPOINT were demonstrated.
- Rollback verification confirmed that original data was preserved.

### Phase 5 Deliverables
- [PL/SQL Documentation](plsql/README.md)
- [Procedures](plsql/procedures/)
- [Functions](plsql/functions/)
- [Packages](plsql/packages/)
- [Analytical Queries](plsql/analytics/)
- [Test Scripts](tests/)
- [Test Results](tests/phase5_test_results.md)
- [Screenshots](screenshots/)

Phase 5 Status: Completed

## Phase 6 – Advanced Programming and Auditing

This phase implemented weekday and public holiday restrictions,
database triggers, autonomous audit logging, role-based security,
SQL injection prevention, and SQL Trace performance analysis.

### Phase 6 Deliverables

- [Triggers and Functions](plsql/triggers/)
- [Audit Log Queries](queries/31_verify_audit_log.sql)
- [Test Scripts](tests/)
- [SQL Trace and TKPROF Reports](trace/)
- [Phase 6 Report](docs/phase6_report.pdf)
- [Screenshots](screenshots/)

Phase 6 Status: Completed

## Phase 7 – Innovation and Final Integration

The interactive maintenance dashboard was implemented using Oracle APEX 24.2 and ORDS 26.3.2. Application 100 uses the VEHMAINT_APEX schema and reads data from NISE_ADMIN through three SELECT grants on database views.

- Four KPI cards showing vehicle counts, maintenance status and total maintenance cost.
- Four charts showing maintenance status, cost by maintenance type, monthly cost trends and vehicle model distribution.
- Interactive vehicle records report with search and filtering. Report filters do not change the dashboard charts.
- Database business logic remains in PL/SQL.

### Dashboard Results

| Metric | Result |
|---|---:|
| Total vehicles | 92,000 |
| Maintenance required | 70,655 |
| Maintenance not required | 21,345 |
| Total maintenance cost | 95,956,436.56 |

Currency is not specified in the source dataset.

### Innovation Deliverables

- [Innovation documentation](innovation/README.md)
- [APEX application export](innovation/f100.sql)
- [Read-only grants](innovation/apex_grants.sql)
- [Dashboard screenshot](innovation/screenshots/01_maintenance_dashboard.png)
- [Vehicle records](innovation/screenshots/02_vehicle_records.png)
- [Filtered vehicle records](innovation/screenshots/03_filtered_vehicle_records.png)

### Data Pipeline

![Data Pipeline](docs/pipeline/data_pipeline.png)

[Editable Draw.io pipeline](docs/pipeline/data_pipeline.drawio)

The pipeline covers dataset sourcing, quality assessment and normalization, database configuration, cleaning and loading, PL/SQL logic, security and auditing, APEX visualization and final results.

## Installation and Execution Order

Use Oracle Database 21c XE and SQL Developer. Run scripts in script mode (F5) using the appropriate connection. Review local file paths, passwords and prerequisites before executing. Setup and import have not been tested together on a fresh installation. Do not rerun creation or loading scripts against an existing populated database without reviewing them.

### 1. Database setup (SYS as SYSDBA)

Run the scripts in [database/setup/](database/setup/) in order:

1. `01_create_pdb.sql`
2. `02_create_user.sql`
3. `03_tablespaces.sql`
4. `04_archive_log.sql`
5. `05_verify.sql`

Ensure the PDB is open, the administrator exists and the required tablespaces are available. Review the container context and administrator creation requirements before executing the setup scripts. ARCHIVELOG configuration is a CDB-level operation.

### 2. Physical design and loading (NISE_ADMIN in project PDB)

Run [database/ddl/](database/ddl/) scripts in order:

1. `01_create_tables.sql`
2. `02_constraints.sql`
3. `03_indexes.sql`
4. `04_views.sql`

Run [database/dml/](database/dml/) scripts in order:

1. `05_staging_load.sql` – prepare staging and import the original CSV using SQL Developer as required.
2. `06_clean.sql`
3. `07_load_tables.sql`

Run [database/tests/](database/tests/) scripts `08_constraint_tests.sql`, `09_cascade_tests.sql` and `10_validation.sql`. Run [Phase 4 reporting queries](queries/phase4_test_queries.sql).

### 3. PL/SQL development

As NISE_ADMIN, execute the numbered scripts in [procedures](plsql/procedures/) (01–03), [functions](plsql/functions/) (04–06), [packages](plsql/packages/) (07–08), then [analytics](plsql/analytics/) (09–11). Execute [test scripts](tests/) 12–18 in numerical order before installing the restriction triggers.

### 4. Security and auditing

As NISE_ADMIN, execute the following scripts in [plsql/triggers/](plsql/triggers/):

- `19_create_audit_tables.sql`, `20_insert_holidays.sql`, `21_restriction_function.sql`, `22_audit_logging_procedure.sql`.
- `23_simple_triggers.sql`, `24_compound_trigger.sql`, `25_remaining_table_triggers.sql`.
- Run `26_test_restriction_function.sql` from `tests/`.
- `27_test_date_package.sql`, `28_enable_controlled_testing.sql`.
- Run tests 29–30 from `tests/` and [audit verification](queries/31_verify_audit_log.sql).
- Run `32_security_roles.sql` and `33_create_security_users.sql` with an account authorized to create roles and users and grant the required privileges in the project PDB. Supply local passwords securely.
- Run tests 34 and 35 using the reader and employee accounts respectively.
- Run `36_sql_injection_protection.sql` as NISE_ADMIN.
- Run trace scripts 37 and 38 from [trace/](trace/) as NISE_ADMIN and process the generated trace files with TKPROF.

Weekday and public holiday DML restrictions are enforced through triggers. The controlled test-date package is for administrator testing only; reset the test date after each test. Refresh the holiday calendar as needed. Audit entries record permitted and denied trigger actions; a permitted action is not necessarily committed.

### 5. APEX dashboard

Follow the [innovation installation instructions](innovation/README.md). Install APEX and configure ORDS, create the workspace and VEHMAINT_APEX schema, execute `apex_grants.sql` as SYS in the project PDB, and import `f100.sql` into the workspace using the correct parsing schema. Start ORDS locally and sign in to run the application. Do not publish passwords, wallet files or private configuration.

## Challenges and Solutions

- Dataset normalization: separated repeated categories into lookup tables and linked them using foreign keys.
- Data integrity: implemented constraints and tested invalid values, duplicate keys and delete rules.
- APEX connectivity: resolved the locked APEX_PUBLIC_USER account and verified read-only view access.
- Dashboard chart configuration: corrected SQL series and label/value mappings.
- Security testing: used a controlled administrator test date and transaction rollback to preserve source data.

## Future Improvements

- Support multiple maintenance events per vehicle instead of a single dataset snapshot.
- Automate public holiday calendar updates.
- Add authorized maintenance request and repair workflows using PL/SQL.
- Extend maintenance analytics and alerting.

## References

Dataset Engineer. (n.d.). *Logistics vehicle maintenance history dataset* [Data set]. Kaggle. https://www.kaggle.com/datasets/datasetengineer/logistics-vehicle-maintenance-history-dataset

Creative Commons. (n.d.). *CC0 1.0 Universal*. https://creativecommons.org/publicdomain/zero/1.0/

Oracle. (n.d.). *Oracle Database 21c documentation*. https://docs.oracle.com/en/database/oracle/oracle-database/21/

Oracle. (n.d.). *Oracle APEX 24.2 documentation*. https://docs.oracle.com/en/database/oracle/apex/24.2/

Additional research references are recorded in the project research log.

## Project Status

Phases 1–6 implemented. Phase 7 dashboard and pipeline completed; final presentation, repository review and live demonstration preparation remain.
