# Normalization — UNF to 3NF

## 1. Source and record grain
The source is `data/raw/logistics_dataset_with_maintenance_required.csv`. It contains 92,000 rows and 27 columns. Each source row is one vehicle snapshot/maintenance assessment, identified by `Vehicle_ID`. In the inspected file, `Vehicle_ID` is unique.

## 2. UNF — Unnormalised Form
The source arrives as one wide CSV record containing vehicle, operational, condition, route/environment and maintenance attributes together. It is treated as the starting UNF representation for the exercise. The sample below shows three actual records from the untouched file. There is no nested JSON array or visible repeating list in a row.

| Vehicle_ID | Make_and_Model | Year_of_Manufacture | Vehicle_Type | Usage_Hours | Route_Info | Load_Capacity | Actual_Load | Last_Maintenance_Date | Maintenance_Type | Maintenance_Cost | Engine_Temperature | Tire_Pressure | Fuel_Consumption | Battery_Status | Vibration_Levels | Oil_Quality | Brake_Condition | Failure_History | Anomalies_Detected | Predictive_Score | Maintenance_Required | Weather_Conditions | Road_Conditions | Delivery_Times | Downtime_Maintenance | Impact_on_Efficiency |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | Ford F-150 | 2022 | Truck | 530 | Rural | 7.535 | 9.004 | 2023-04-09 | Oil Change | 110.165 | 120.000 | 20.000 | 5.000 | 45.000 | 2.247 | 80.394 | Good | 1 | 0 | 0.172 | 1 | Clear | Highway | 30.000 | 0.094 | 0.150 |
| 2 | Volvo FH | 2015 | Van | 10679 | Rural | 7.672 | 6.112 | 2023-07-20 | Tire Rotation | 265.898 | 120.000 | 20.000 | 5.000 | 45.000 | 0.851 | 91.302 | Fair | 1 | 0 | 0.247 | 1 | Clear | Rural | 30.000 | 3.361 | 0.343 |
| 3 | Chevy Silverado | 2022 | Van | 4181 | Rural | 2.901 | 3.006 | 2023-03-17 | Oil Change | 412.483 | 120.000 | 55.000 | 13.007 | 50.000 | 4.985 | 70.109 | Good | 1 | 1 | 0.455 | 1 | Clear | Highway | 48.628 | 1.365 | 0.100 |

**Observation:** The source is already flat in shape, but combines several subject areas in one wide relation. The term UNF here identifies the original, unseparated source structure; it does not imply that a repeating group was found.

## 3. 1NF — First Normal Form
1NF requires each field to contain a single, atomic value and each row to be identifiable. The inspected CSV has no multi-valued/list columns and uses `Vehicle_ID` as a unique row identifier. Therefore the 1NF sample has the same three source rows and the same columns; no repeating-group split is required.

| Vehicle_ID | Make_and_Model | Year_of_Manufacture | Vehicle_Type | Usage_Hours | Route_Info | Load_Capacity | Actual_Load | Last_Maintenance_Date | Maintenance_Type | Maintenance_Cost |
|---|---|---|---|---|---|---|---|---|---|---|
| 1 | Ford F-150 | 2022 | Truck | 530 | Rural | 7.535 | 9.004 | 2023-04-09 | Oil Change | 110.165 |
| 2 | Volvo FH | 2015 | Van | 10679 | Rural | 7.672 | 6.112 | 2023-07-20 | Tire Rotation | 265.898 |
| 3 | Chevy Silverado | 2022 | Van | 4181 | Rural | 2.901 | 3.006 | 2023-03-17 | Oil Change | 412.483 |

The table above is a readable excerpt of the same real 1NF rows; the remaining source attributes stay as atomic columns in the relation.

## 4. 2NF — Second Normal Form
2NF requires 1NF and no non-key attribute to depend on only part of a composite candidate key. The source key is the single column `Vehicle_ID`, not a composite key. A single-column key has no proper subset, so **partial dependency is not possible**. The 2NF relation therefore remains unchanged from 1NF. No partial-dependency split is claimed.

### Three real 2NF rows

Because the primary key is the single attribute `Vehicle_ID`, no partial dependency exists and the 2NF relation remains the same wide relation as 1NF. These three full source rows are therefore also the 2NF sample.

| Vehicle_ID | Make_and_Model | Year_of_Manufacture | Vehicle_Type | Usage_Hours | Route_Info | Load_Capacity | Actual_Load | Last_Maintenance_Date | Maintenance_Type | Maintenance_Cost | Engine_Temperature | Tire_Pressure | Fuel_Consumption | Battery_Status | Vibration_Levels | Oil_Quality | Brake_Condition | Failure_History | Anomalies_Detected | Predictive_Score | Maintenance_Required | Weather_Conditions | Road_Conditions | Delivery_Times | Downtime_Maintenance | Impact_on_Efficiency |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | Ford F-150 | 2022 | Truck | 530 | Rural | 7.535 | 9.004 | 2023-04-09 | Oil Change | 110.165 | 120.000 | 20.000 | 5.000 | 45.000 | 2.247 | 80.394 | Good | 1 | 0 | 0.172 | 1 | Clear | Highway | 30.000 | 0.094 | 0.150 |
| 2 | Volvo FH | 2015 | Van | 10679 | Rural | 7.672 | 6.112 | 2023-07-20 | Tire Rotation | 265.898 | 120.000 | 20.000 | 5.000 | 45.000 | 0.851 | 91.302 | Fair | 1 | 0 | 0.247 | 1 | Clear | Rural | 30.000 | 3.361 | 0.343 |
| 3 | Chevy Silverado | 2022 | Van | 4181 | Rural | 2.901 | 3.006 | 2023-03-17 | Oil Change | 412.483 | 120.000 | 55.000 | 13.007 | 50.000 | 4.985 | 70.109 | Good | 1 | 1 | 0.455 | 1 | Clear | Highway | 48.628 | 1.365 | 0.100 |

## 5. 3NF — Third Normal Form
A relation is in 3NF when it is in 2NF and every non-key attribute depends on a candidate key, the whole key, and nothing but the key. The inspected source has a single-column candidate key, `Vehicle_ID`, so it has no partial dependencies. The source fields alone do not establish a clear non-key-to-non-key dependency that would justify claiming a specific transitive-dependency removal. For that reason, this report does **not** claim that every table split below removes a proven transitive dependency from the original CSV.

Instead, the proposed logical design separates the wide source into vehicle, operation, health and maintenance subject areas, and moves repeated category labels into reference tables. This makes the data easier to manage and helps enforce consistent category values. Under the functional dependencies stated below, each proposed relation has its descriptive attributes determined by a key. The category identifiers are new surrogate keys created for the relational design; they are not present in, and do not alter, the untouched raw CSV.

### Reference tables and their functional dependencies
The following dependencies apply **inside the proposed reference tables**. They explain how each reference row is identified; by themselves, they are not proof that the original CSV contained a transitive dependency.

- `VEHICLE_MODEL`: `model_id → model_name`.
- `VEHICLE_TYPE`: `vehicle_type_id → vehicle_type_name`.
- `MAINTENANCE_TYPE`: `maintenance_type_id → maintenance_type_name`.
- `ROUTE_TYPE`: `route_type_id → route_name`.
- `WEATHER_CONDITION`: `weather_condition_id → weather_name`.
- `ROAD_CONDITION`: `road_condition_id → road_condition_name`.
- `BRAKE_CONDITION`: `brake_condition_id → brake_condition_name`.

The remaining vehicle-specific attributes are stored in `VEHICLE`, `VEHICLE_OPERATION`, `VEHICLE_HEALTH` and `MAINTENANCE_RECORD`. Each of the first three uses `vehicle_id` as its key for the one-row-per-vehicle snapshot represented by this dataset. `MAINTENANCE_RECORD` uses its generated `maintenance_record_id` as its primary key and `vehicle_id` as a UNIQUE alternate key for this particular source grain. Thus, within the proposed design, the non-key attributes in each relation are determined by a candidate key. If the project later stores multiple maintenance events for one vehicle, `vehicle_id` must no longer be UNIQUE in `MAINTENANCE_RECORD`.

No dependency such as `Make_and_Model → Vehicle_Type` is assumed: the source shows both vehicle types for each model, so vehicle type remains an attribute of the vehicle. No many-to-many relationship or list-valued field is present in the supplied CSV, so no junction table is justified by this source.

### Proposed 3NF relations
1. `VEHICLE` — one row per source vehicle.
2. `VEHICLE_OPERATION` — the operating/load/route/environment snapshot for a vehicle.
3. `VEHICLE_HEALTH` — measured condition indicators for a vehicle.
4. `MAINTENANCE_RECORD` — the maintenance snapshot/assessment supplied for a vehicle.
5. `VEHICLE_MODEL` — model labels.
6. `VEHICLE_TYPE` — vehicle type labels.
7. `MAINTENANCE_TYPE` — maintenance type labels.
8. `ROUTE_TYPE` — route labels.
9. `WEATHER_CONDITION` — weather labels.
10. `ROAD_CONDITION` — road labels.
11. `BRAKE_CONDITION` — brake-condition labels.

### Example reference rows derived from the source

**VEHICLE_MODEL**

| model_id | model_name |
|---|---|
| 1 | Chevy Silverado |
| 2 | Ford F-150 |
| 3 | Tesla Semi |
| 4 | Volvo FH |

**VEHICLE_TYPE**

| vehicle_type_id | vehicle_type_name |
|---|---|
| 1 | Truck |
| 2 | Van |

**MAINTENANCE_TYPE**

| maintenance_type_id | maintenance_type_name |
|---|---|
| 1 | Engine Overhaul |
| 2 | Oil Change |
| 3 | Tire Rotation |

**ROUTE_TYPE**

| route_type_id | route_name |
|---|---|
| 1 | Highway |
| 2 | Rural |
| 3 | Urban |

**WEATHER_CONDITION**

| weather_condition_id | weather_name |
|---|---|
| 1 | Clear |
| 2 | Rainy |
| 3 | Snowy |
| 4 | Windy |

**ROAD_CONDITION**

| road_condition_id | road_condition_name |
|---|---|
| 1 | Highway |
| 2 | Rural |
| 3 | Urban |

**BRAKE_CONDITION**

| brake_condition_id | brake_condition_name |
|---|---|
| 1 | Fair |
| 2 | Good |
| 3 | Poor |

### Three real vehicle examples mapped to the 3NF tables
The values below are taken from source rows 1–3. Reference IDs are assigned for this logical design only.

**VEHICLE**
| vehicle_id | model_id | vehicle_type_id | year_of_manufacture | load_capacity |
|---|---|---|---|---|
| 1 | 2 | 1 | 2022 | 7.535 |
| 2 | 4 | 2 | 2015 | 7.672 |
| 3 | 1 | 2 | 2022 | 2.901 |
**VEHICLE_OPERATION**

| vehicle_id | usage_hours | actual_load | route_type_id | weather_condition_id | road_condition_id | delivery_times | impact_on_efficiency |
|---|---|---|---|---|---|---|---|
| 1 | 530 | 9.004 | 2 | 1 | 1 | 30.000 | 0.150 |
| 2 | 10679 | 6.112 | 2 | 1 | 2 | 30.000 | 0.343 |
| 3 | 4181 | 3.006 | 2 | 1 | 1 | 48.628 | 0.100 |
**VEHICLE_HEALTH**

| vehicle_id | engine_temperature | tire_pressure | fuel_consumption | battery_status | vibration_levels | oil_quality | brake_condition_id | predictive_score |
|---|---|---|---|---|---|---|---|---|
| 1 | 120.000 | 20.000 | 5.000 | 45.000 | 2.247 | 80.394 | 2 | 0.172 |
| 2 | 120.000 | 20.000 | 5.000 | 45.000 | 0.851 | 91.302 | 1 | 0.247 |
| 3 | 120.000 | 55.000 | 13.007 | 50.000 | 4.985 | 70.109 | 2 | 0.455 |
**MAINTENANCE_RECORD**

| maintenance_record_id* | vehicle_id | last_maintenance_date | maintenance_type_id | maintenance_cost | failure_history | anomalies_detected | maintenance_required | downtime_maintenance |
|---|---|---|---|---|---|---|---|---|
| 1 | 1 | 2023-04-09 | 2 | 110.165 | 1 | 0 | 1 | 0.094 |
| 2 | 2 | 2023-07-20 | 3 | 265.898 | 1 | 0 | 1 | 3.361 |
| 3 | 3 | 2023-03-17 | 2 | 412.483 | 1 | 1 | 1 | 1.365 |
`maintenance_record_id*` is a proposed generated key because the raw source has no separate maintenance-event identifier. For this one-row-per-vehicle source, `vehicle_id` is also declared UNIQUE in `MAINTENANCE_RECORD` so the imported snapshot cannot create multiple maintenance rows for the same vehicle. If future project data contains multiple dated maintenance events per vehicle, that uniqueness rule should be removed and the relationship changed to one-to-many.

## 6. Field mapping and Phase IV conversion checklist
Every raw column is retained. The complete raw-field-to-table/column mapping and type-conversion notes are in `data_dictionary.md`. The key conversion to plan for is `Last_Maintenance_Date` (CSV text → date). Numeric CSV values should be loaded into numeric database columns after range and precision validation. No Oracle data types or sizes are assigned in Phase II, as instructed.

## 7. Assumptions and limitations
- The file has one record per `Vehicle_ID`, so it describes one snapshot/assessment per vehicle rather than a multi-event service history.
- The source does not contain technicians, operators, supervisors, spare-parts inventory, work orders or repair line items. Those may be introduced in later project phases only if supported by the approved business process and clearly labelled as project-created entities, not as source fields.
- The logical design uses reference tables for repeated category labels. Surrogate IDs are design identifiers and will be generated in Oracle in Phase IV.
- `Engine_Temperature` is constant in the source; preserve it now and investigate during Phase IV.
