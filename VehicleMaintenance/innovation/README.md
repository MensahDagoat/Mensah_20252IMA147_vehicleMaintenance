# Innovation – Interactive Maintenance Dashboard

## Student Information
- Student Name: NISE Mensah
- Student ID: 20252IMA147
- Group: C
- Project: Vehicle Maintenance Tracking System

## Innovation Overview
The selected innovation is an interactive vehicle maintenance dashboard developed using Oracle APEX. It connects directly to the project database and provides real-time access to stored vehicle maintenance information through visual analytics and interactive reports.

## Technologies Used
- Oracle Database 21c XE
- Oracle APEX 24.2.0
- Oracle REST Data Services (ORDS) 26.3.2
- Java JDK 21
- SQL and PL/SQL

## Database Connection
- PDB: C_20252IMA147_NISE_VEHMAINT_DB
- Database Owner: NISE_ADMIN
- APEX Workspace: VEHICLE_MAINTENANCE
- Parsing Schema: VEHMAINT_APEX
- Application ID: 100

The dashboard retrieves data from the VW_VEHICLE_MAINTENANCE database view.

## Dashboard Features

### Key Performance Indicators
- Total vehicles: 92,000
- Maintenance required: 70,655
- Maintenance not required: 21,345
- Total maintenance cost: 95,956,436.56

### Visual Analytics
- Vehicle Maintenance Status
- Maintenance Cost by Type
- Monthly Maintenance Cost Trend
- Vehicle Distribution by Model

### Interactive Report
Users can search, filter and sort vehicle maintenance records, including vehicle models, maintenance types, costs, dates and maintenance status.

## Security
- Oracle APEX Accounts authentication.
- Separate APEX parsing schema.
- SELECT privileges granted on authorized database views.
- Read-only dashboard and reporting functionality.
- Business rules and database security remain implemented in Oracle PL/SQL.
- Passwords and connection credentials are excluded from the application source.

## How to Install
1. Complete the project database setup and data loading.
2. Install Oracle APEX and configure ORDS in the project PDB.
3. Create the VEHICLE_MAINTENANCE workspace with the VEHMAINT_APEX schema.
4. Grant SELECT privileges on the required views to VEHMAINT_APEX.
5. Import f100.sql through Oracle APEX App Builder.
6. Select VEHMAINT_APEX as the parsing schema.
7. Install and run the application.

## How to Run
1. Start Oracle Database and the ORDS server.
2. Open Oracle APEX at http://localhost:8080/ords/.
3. Sign in to the VEHICLE_MAINTENANCE workspace.
4. Open App Builder and select Application 100.
5. Run the application.
6. Navigate to Maintenance Dashboard.

## Application Source
[Oracle APEX Application Export](f100.sql)

## Screenshots

### Maintenance Dashboard
![Maintenance Dashboard](screenshots/01_maintenance_dashboard.png)

### Vehicle Maintenance Records
![Vehicle Records](screenshots/02_vehicle_records.png)

### Filtered Vehicle Records
![Filtered Vehicle Records](screenshots/03_filtered_vehicle_records.png)

## Testing
The dashboard was successfully executed against the project database containing 92,000 vehicle records. All KPI cards, charts and interactive report features were tested.

The application export was generated successfully. Reinstallation in a separate workspace has not yet been tested.

## Future Improvements
- Automated maintenance notifications.
- Advanced predictive maintenance analytics.
- Dashboard-wide interactive filters.
- Maintenance scheduling functionality.
