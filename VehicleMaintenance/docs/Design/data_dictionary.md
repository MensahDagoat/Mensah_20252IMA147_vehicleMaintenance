# Logical Data Dictionary — Vehicle Maintenance Tracking System

**Scope:** Phase II logical design only. Per the assignment, Oracle data types and sizes are intentionally omitted.

## Relationship summary
- `VEHICLE_MODEL` 1-to-many `VEHICLE`
- `VEHICLE_TYPE` 1-to-many `VEHICLE`
- `VEHICLE` 1-to-0/1 `VEHICLE_OPERATION` (one source snapshot per vehicle)
- `VEHICLE` 1-to-0/1 `VEHICLE_HEALTH` (one source snapshot per vehicle)
- `VEHICLE` 1-to-0/1 `MAINTENANCE_RECORD` (one source maintenance snapshot per vehicle)
- `ROUTE_TYPE`, `WEATHER_CONDITION`, and `ROAD_CONDITION` each 1-to-many `VEHICLE_OPERATION`
- `BRAKE_CONDITION` 1-to-many `VEHICLE_HEALTH`
- `MAINTENANCE_TYPE` 1-to-many `MAINTENANCE_RECORD`

The one-to-zero-or-one relationships reflect this specific input file: each vehicle has exactly one operation, health and maintenance row in the source. The logical model permits an absent child row (`0..1`) so incomplete snapshots can be represented later. No many-to-many relationship appears in the raw dataset, so no junction table is required.

## Table definitions

### VEHICLE_MODEL

| Column | Key / constraint | Meaning | Required? | Unique? |
|---|---|---|---|---|
| model_id | PK | Generated identifier for one vehicle make/model label. | Yes | Yes |
| model_name | UQ | Vehicle make and model as supplied (e.g., Ford F-150). | Yes | Yes |

### VEHICLE_TYPE

| Column | Key / constraint | Meaning | Required? | Unique? |
|---|---|---|---|---|
| vehicle_type_id | PK | Generated identifier for a vehicle type. | Yes | Yes |
| vehicle_type_name | UQ | Vehicle type label (e.g., Truck or Van). | Yes | Yes |

### VEHICLE

| Column | Key / constraint | Meaning | Required? | Unique? |
|---|---|---|---|---|
| vehicle_id | PK | Source vehicle identifier; one row per Vehicle_ID in the raw file. | Yes | Yes |
| model_id | FK | References VEHICLE_MODEL.model_id. | Yes | No |
| vehicle_type_id | FK | References VEHICLE_TYPE.vehicle_type_id. | Yes | No |
| year_of_manufacture | — | Vehicle manufacture year. | Yes | No |
| load_capacity | — | Recorded vehicle load capacity. | Yes | No |

### ROUTE_TYPE

| Column | Key / constraint | Meaning | Required? | Unique? |
|---|---|---|---|---|
| route_type_id | PK | Generated identifier for route category. | Yes | Yes |
| route_name | UQ | Route category (Highway, Rural or Urban). | Yes | Yes |

### WEATHER_CONDITION

| Column | Key / constraint | Meaning | Required? | Unique? |
|---|---|---|---|---|
| weather_condition_id | PK | Generated identifier for weather category. | Yes | Yes |
| weather_name | UQ | Weather label (Clear, Rainy, Snowy or Windy). | Yes | Yes |

### ROAD_CONDITION

| Column | Key / constraint | Meaning | Required? | Unique? |
|---|---|---|---|---|
| road_condition_id | PK | Generated identifier for road category. | Yes | Yes |
| road_condition_name | UQ | Road-condition label (Highway, Rural or Urban). | Yes | Yes |

### VEHICLE_OPERATION

| Column | Key / constraint | Meaning | Required? | Unique? |
|---|---|---|---|---|
| vehicle_id | PK, FK | References VEHICLE.vehicle_id; one operational snapshot per vehicle in this dataset. | Yes | Yes |
| usage_hours | — | Recorded vehicle usage hours. | Yes | No |
| actual_load | — | Actual load carried by the vehicle. | Yes | No |
| route_type_id | FK | References ROUTE_TYPE.route_type_id. | Yes | No |
| weather_condition_id | FK | References WEATHER_CONDITION.weather_condition_id. | Yes | No |
| road_condition_id | FK | References ROAD_CONDITION.road_condition_id. | Yes | No |
| delivery_times | — | Recorded delivery-time measure; unit/meaning must be confirmed in Phase IV. | Yes | No |
| impact_on_efficiency | — | Recorded efficiency-impact measure. | Yes | No |

### BRAKE_CONDITION

| Column | Key / constraint | Meaning | Required? | Unique? |
|---|---|---|---|---|
| brake_condition_id | PK | Generated identifier for brake-condition category. | Yes | Yes |
| brake_condition_name | UQ | Brake condition label (Good, Fair or Poor). | Yes | Yes |

### VEHICLE_HEALTH

| Column | Key / constraint | Meaning | Required? | Unique? |
|---|---|---|---|---|
| vehicle_id | PK, FK | References VEHICLE.vehicle_id; one health snapshot per vehicle in this dataset. | Yes | Yes |
| engine_temperature | — | Recorded engine-temperature value; source value is constant at 120.0. | Yes | No |
| tire_pressure | — | Recorded tire-pressure measure. | Yes | No |
| fuel_consumption | — | Recorded fuel-consumption measure; unit must be confirmed. | Yes | No |
| battery_status | — | Recorded battery-status measure. | Yes | No |
| vibration_levels | — | Recorded vibration measure. | Yes | No |
| oil_quality | — | Recorded oil-quality measure. | Yes | No |
| brake_condition_id | FK | References BRAKE_CONDITION.brake_condition_id. | Yes | No |
| predictive_score | — | Recorded predictive score; source values range from 0 to less than 1. | Yes | No |

### MAINTENANCE_TYPE

| Column | Key / constraint | Meaning | Required? | Unique? |
|---|---|---|---|---|
| maintenance_type_id | PK | Generated identifier for maintenance type. | Yes | Yes |
| maintenance_type_name | UQ | Maintenance category (Oil Change, Tire Rotation or Engine Overhaul). | Yes | Yes |

### MAINTENANCE_RECORD

| Column | Key / constraint | Meaning | Required? | Unique? |
|---|---|---|---|---|
| maintenance_record_id | PK | Generated identifier because the raw file has no maintenance-event ID. | Yes | Yes |
| vehicle_id | FK, UQ | References VEHICLE.vehicle_id; UNIQUE because the source has one maintenance snapshot per vehicle. | Yes | Yes |
| last_maintenance_date | — | Date of the vehicle's last maintenance; source is text formatted as YYYY-MM-DD. | Yes | No |
| maintenance_type_id | FK | References MAINTENANCE_TYPE.maintenance_type_id. | Yes | No |
| maintenance_cost | — | Recorded maintenance cost; currency is not specified in the CSV. | Yes | No |
| failure_history | — | Binary indicator (0/1) for failure history. | Yes | No |
| anomalies_detected | — | Binary indicator (0/1) for detected anomalies. | Yes | No |
| maintenance_required | — | Binary maintenance-required indicator (0/1). | Yes | No |
| downtime_maintenance | — | Recorded maintenance downtime measure; unit must be confirmed. | Yes | No |

## Complete raw-field mapping and Phase IV conversion notes

All 27 source fields are retained. The conversion notes identify likely database handling; they are not Oracle datatype declarations.

| Raw CSV field | Target table.column | Phase IV handling / conversion |
|---|---|---|
| Vehicle_ID | VEHICLE.vehicle_id | Identifier; preserve as a whole-number key. |
| Make_and_Model | VEHICLE_MODEL.model_name (via VEHICLE.model_id) | Text category; map distinct labels to reference IDs. |
| Year_of_Manufacture | VEHICLE.year_of_manufacture | Whole number; validate year range. |
| Vehicle_Type | VEHICLE_TYPE.vehicle_type_name (via VEHICLE.vehicle_type_id) | Text category; map distinct labels to reference IDs. |
| Usage_Hours | VEHICLE_OPERATION.usage_hours | Whole number; field name specifies hours. Validate allowed range. |
| Route_Info | ROUTE_TYPE.route_name (via VEHICLE_OPERATION.route_type_id) | Text category; map distinct labels to reference IDs. |
| Load_Capacity | VEHICLE.load_capacity | Numeric; retain precision and confirm unit. |
| Actual_Load | VEHICLE_OPERATION.actual_load | Numeric; retain precision; investigate values exceeding capacity. |
| Last_Maintenance_Date | MAINTENANCE_RECORD.last_maintenance_date | CSV text YYYY-MM-DD → date after validation. |
| Maintenance_Type | MAINTENANCE_TYPE.maintenance_type_name (via MAINTENANCE_RECORD.maintenance_type_id) | Text category; map distinct labels to reference IDs. |
| Maintenance_Cost | MAINTENANCE_RECORD.maintenance_cost | Numeric; currency not stated—do not assume. |
| Engine_Temperature | VEHICLE_HEALTH.engine_temperature | Numeric; constant 120.0 in all rows; investigate. |
| Tire_Pressure | VEHICLE_HEALTH.tire_pressure | Numeric; confirm unit. |
| Fuel_Consumption | VEHICLE_HEALTH.fuel_consumption | Numeric; confirm unit. |
| Battery_Status | VEHICLE_HEALTH.battery_status | Numeric; confirm scale/meaning. |
| Vibration_Levels | VEHICLE_HEALTH.vibration_levels | Numeric; confirm measurement unit. |
| Oil_Quality | VEHICLE_HEALTH.oil_quality | Numeric; confirm scale. |
| Brake_Condition | BRAKE_CONDITION.brake_condition_name (via VEHICLE_HEALTH.brake_condition_id) | Text category; map distinct labels to reference IDs. |
| Failure_History | MAINTENANCE_RECORD.failure_history | Binary numeric flag (0/1); validate allowed values. |
| Anomalies_Detected | MAINTENANCE_RECORD.anomalies_detected | Binary numeric flag (0/1); validate allowed values. |
| Predictive_Score | VEHICLE_HEALTH.predictive_score | Numeric; validate expected score range. |
| Maintenance_Required | MAINTENANCE_RECORD.maintenance_required | Binary numeric flag (0/1); validate allowed values. |
| Weather_Conditions | WEATHER_CONDITION.weather_name (via VEHICLE_OPERATION.weather_condition_id) | Text category; map distinct labels to reference IDs. |
| Road_Conditions | ROAD_CONDITION.road_condition_name (via VEHICLE_OPERATION.road_condition_id) | Text category; map distinct labels to reference IDs. |
| Delivery_Times | VEHICLE_OPERATION.delivery_times | Numeric; confirm unit and whether this is duration or time-of-day. |
| Downtime_Maintenance | MAINTENANCE_RECORD.downtime_maintenance | Numeric; confirm unit. |
| Impact_on_Efficiency | VEHICLE_OPERATION.impact_on_efficiency | Numeric; confirm scale/meaning. |

## Constraints and notes
- Primary keys uniquely identify rows in each relation.
- Reference names have UNIQUE constraints to prevent duplicate category labels.
- All source attributes were present in all 92,000 rows in the inspected file; therefore the mapped source columns are marked required for the initial import design. Reassess if later operational requirements permit missing values.
- `MAINTENANCE_RECORD.vehicle_id` is UNIQUE for this snapshot import. Remove that uniqueness only if future source data contains multiple maintenance events per vehicle.
- No source field is dropped.
- No Oracle data types or sizes are specified in this Phase II dictionary, as required by the assignment.
