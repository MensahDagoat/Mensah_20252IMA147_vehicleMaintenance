-- Nise Mensah | 20252IMA147 | Group C
-- Vehicle Maintenance Tracking System
-- Phase 4 Task 7: raw staging table
SHOW CON_NAME;
CREATE TABLE stg_vehicle_raw (
 vehicle_id VARCHAR2(100),
 make_and_model VARCHAR2(200),
 year_of_manufacture VARCHAR2(100),
 vehicle_type VARCHAR2(100),
 usage_hours VARCHAR2(100),
 route_info VARCHAR2(100),
 load_capacity VARCHAR2(100),
 actual_load VARCHAR2(100),
 last_maintenance_date VARCHAR2(100),
 maintenance_type VARCHAR2(100),
 maintenance_cost VARCHAR2(100),
 engine_temperature VARCHAR2(100),
 tire_pressure VARCHAR2(100),
 fuel_consumption VARCHAR2(100),
 battery_status VARCHAR2(100),
 vibration_levels VARCHAR2(100),
 oil_quality VARCHAR2(100),
 brake_condition VARCHAR2(100),
 failure_history VARCHAR2(100),
 anomalies_detected VARCHAR2(100),
 predictive_score VARCHAR2(100),
 maintenance_required VARCHAR2(100),
 weather_conditions VARCHAR2(100),
 road_conditions VARCHAR2(100),
 delivery_times VARCHAR2(100),
 downtime_maintenance VARCHAR2(100),
 impact_on_efficiency VARCHAR2(100)
) TABLESPACE VEHMAINT_DATA;
-- Import logistics_dataset_with_maintenance_required.csv using SQL Developer:
-- Right-click STG_VEHICLE_RAW > Import Data; CSV, header row, map by name.
-- After successful import, commit and run the following verification separately.
-- COMMIT;
-- SELECT COUNT(*) AS raw_rows FROM stg_vehicle_raw;
