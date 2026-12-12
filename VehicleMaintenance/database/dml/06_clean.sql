-- Student: NISE Mensah | ID: 20252IMA147 | Group C
-- Project: Vehicle Maintenance Tracking System
-- Phase 4 Task 8: clean and convert raw data without changing it.
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK
SHOW CON_NAME;
ALTER SESSION SET NLS_NUMERIC_CHARACTERS = '.,';
SELECT COUNT(*) AS raw_rows FROM stg_vehicle_raw;
SELECT COUNT(*) AS trimmed_distinct_rows FROM (SELECT DISTINCT
    TRIM(vehicle_id),
    TRIM(make_and_model),
    TRIM(year_of_manufacture),
    TRIM(vehicle_type),
    TRIM(usage_hours),
    TRIM(route_info),
    TRIM(load_capacity),
    TRIM(actual_load),
    TRIM(last_maintenance_date),
    TRIM(maintenance_type),
    TRIM(maintenance_cost),
    TRIM(engine_temperature),
    TRIM(tire_pressure),
    TRIM(fuel_consumption),
    TRIM(battery_status),
    TRIM(vibration_levels),
    TRIM(oil_quality),
    TRIM(brake_condition),
    TRIM(failure_history),
    TRIM(anomalies_detected),
    TRIM(predictive_score),
    TRIM(maintenance_required),
    TRIM(weather_conditions),
    TRIM(road_conditions),
    TRIM(delivery_times),
    TRIM(downtime_maintenance),
    TRIM(impact_on_efficiency)
FROM stg_vehicle_raw);
CREATE TABLE stg_vehicle_clean TABLESPACE VEHMAINT_DATA AS
SELECT DISTINCT
    TO_NUMBER(TRIM(vehicle_id)) AS vehicle_id,
    CASE UPPER(TRIM(make_and_model)) WHEN 'FORD F-150' THEN 'Ford F-150' WHEN 'VOLVO FH' THEN 'Volvo FH' WHEN 'TESLA SEMI' THEN 'Tesla Semi' WHEN 'CHEVY SILVERADO' THEN 'Chevy Silverado' ELSE TRIM(make_and_model) END AS make_and_model,
    TO_NUMBER(TRIM(year_of_manufacture)) AS year_of_manufacture,
    INITCAP(TRIM(vehicle_type)) AS vehicle_type,
    TO_NUMBER(TRIM(usage_hours)) AS usage_hours,
    INITCAP(TRIM(route_info)) AS route_info,
    TO_NUMBER(TRIM(load_capacity)) AS load_capacity,
    TO_NUMBER(TRIM(actual_load)) AS actual_load,
    TO_DATE(TRIM(last_maintenance_date), 'FXYYYY-MM-DD') AS last_maintenance_date,
    INITCAP(TRIM(maintenance_type)) AS maintenance_type,
    TO_NUMBER(TRIM(maintenance_cost)) AS maintenance_cost,
    TO_NUMBER(TRIM(engine_temperature)) AS engine_temperature,
    TO_NUMBER(TRIM(tire_pressure)) AS tire_pressure,
    TO_NUMBER(TRIM(fuel_consumption)) AS fuel_consumption,
    TO_NUMBER(TRIM(battery_status)) AS battery_status,
    TO_NUMBER(TRIM(vibration_levels)) AS vibration_levels,
    TO_NUMBER(TRIM(oil_quality)) AS oil_quality,
    INITCAP(TRIM(brake_condition)) AS brake_condition,
    TO_NUMBER(TRIM(failure_history)) AS failure_history,
    TO_NUMBER(TRIM(anomalies_detected)) AS anomalies_detected,
    TO_NUMBER(TRIM(predictive_score)) AS predictive_score,
    TO_NUMBER(TRIM(maintenance_required)) AS maintenance_required,
    INITCAP(TRIM(weather_conditions)) AS weather_conditions,
    INITCAP(TRIM(road_conditions)) AS road_conditions,
    TO_NUMBER(TRIM(delivery_times)) AS delivery_times,
    TO_NUMBER(TRIM(downtime_maintenance)) AS downtime_maintenance,
    TO_NUMBER(TRIM(impact_on_efficiency)) AS impact_on_efficiency
FROM stg_vehicle_raw;
SELECT COUNT(*) AS cleaned_rows, COUNT(DISTINCT vehicle_id) AS unique_ids
FROM stg_vehicle_clean;
SELECT COUNT(*) AS invalid_rows FROM stg_vehicle_clean
WHERE vehicle_id IS NULL OR
      make_and_model IS NULL OR
      year_of_manufacture IS NULL OR
      vehicle_type IS NULL OR
      usage_hours IS NULL OR
      route_info IS NULL OR
      load_capacity IS NULL OR
      actual_load IS NULL OR
      last_maintenance_date IS NULL OR
      maintenance_type IS NULL OR
      maintenance_cost IS NULL OR
      engine_temperature IS NULL OR
      tire_pressure IS NULL OR
      fuel_consumption IS NULL OR
      battery_status IS NULL OR
      vibration_levels IS NULL OR
      oil_quality IS NULL OR
      brake_condition IS NULL OR
      failure_history IS NULL OR
      anomalies_detected IS NULL OR
      predictive_score IS NULL OR
      maintenance_required IS NULL OR
      weather_conditions IS NULL OR
      road_conditions IS NULL OR
      delivery_times IS NULL OR
      downtime_maintenance IS NULL OR
      impact_on_efficiency IS NULL OR
      vehicle_id != TRUNC(vehicle_id) OR ABS(vehicle_id) >= 10000000000 OR
      year_of_manufacture != TRUNC(year_of_manufacture) OR year_of_manufacture NOT BETWEEN 1886 AND 9999 OR
      usage_hours != TRUNC(usage_hours) OR usage_hours >= 10000000000 OR usage_hours < 0 OR
      load_capacity <= 0 OR actual_load < 0 OR delivery_times < 0 OR
      battery_status < 0 OR fuel_consumption < 0 OR oil_quality < 0 OR
      predictive_score < 0 OR predictive_score >= 1 OR tire_pressure < 0 OR vibration_levels < 0 OR
      maintenance_cost < 0 OR downtime_maintenance < 0 OR
      failure_history NOT IN (0,1) OR anomalies_detected NOT IN (0,1) OR maintenance_required NOT IN (0,1);
SELECT vehicle_id, make_and_model, last_maintenance_date, maintenance_cost
FROM stg_vehicle_clean FETCH FIRST 5 ROWS ONLY;
