-- NISE Mensah | 20252IMA147 | Group C
-- Vehicle Maintenance Tracking System
-- Phase 4 Task 9: Load parents before children.
SHOW CON_NAME;
SET SERVEROUTPUT ON
DECLARE
    n NUMBER;
    expected NUMBER;
BEGIN
    SAVEPOINT before_load;
    SELECT COUNT(*) INTO expected FROM stg_vehicle_clean;
    IF expected <> 92000 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Unexpected clean row count');
    END IF;
    SELECT COUNT(*) INTO n FROM vehicle_model;
    IF n <> 0 THEN RAISE_APPLICATION_ERROR(-20002, 'vehicle_model is not empty'); END IF;
    SELECT COUNT(*) INTO n FROM vehicle_type;
    IF n <> 0 THEN RAISE_APPLICATION_ERROR(-20002, 'vehicle_type is not empty'); END IF;
    SELECT COUNT(*) INTO n FROM route_type;
    IF n <> 0 THEN RAISE_APPLICATION_ERROR(-20002, 'route_type is not empty'); END IF;
    SELECT COUNT(*) INTO n FROM weather_condition;
    IF n <> 0 THEN RAISE_APPLICATION_ERROR(-20002, 'weather_condition is not empty'); END IF;
    SELECT COUNT(*) INTO n FROM road_condition;
    IF n <> 0 THEN RAISE_APPLICATION_ERROR(-20002, 'road_condition is not empty'); END IF;
    SELECT COUNT(*) INTO n FROM brake_condition;
    IF n <> 0 THEN RAISE_APPLICATION_ERROR(-20002, 'brake_condition is not empty'); END IF;
    SELECT COUNT(*) INTO n FROM maintenance_type;
    IF n <> 0 THEN RAISE_APPLICATION_ERROR(-20002, 'maintenance_type is not empty'); END IF;
    SELECT COUNT(*) INTO n FROM vehicle;
    IF n <> 0 THEN RAISE_APPLICATION_ERROR(-20002, 'vehicle is not empty'); END IF;
    SELECT COUNT(*) INTO n FROM vehicle_operation;
    IF n <> 0 THEN RAISE_APPLICATION_ERROR(-20002, 'vehicle_operation is not empty'); END IF;
    SELECT COUNT(*) INTO n FROM vehicle_health;
    IF n <> 0 THEN RAISE_APPLICATION_ERROR(-20002, 'vehicle_health is not empty'); END IF;
    SELECT COUNT(*) INTO n FROM maintenance_record;
    IF n <> 0 THEN RAISE_APPLICATION_ERROR(-20002, 'maintenance_record is not empty'); END IF;
    INSERT INTO vehicle_model (model_name)
    SELECT DISTINCT make_and_model FROM stg_vehicle_clean;
    INSERT INTO vehicle_type (vehicle_type_name)
    SELECT DISTINCT vehicle_type FROM stg_vehicle_clean;
    INSERT INTO route_type (route_name)
    SELECT DISTINCT route_info FROM stg_vehicle_clean;
    INSERT INTO weather_condition (weather_name)
    SELECT DISTINCT weather_conditions FROM stg_vehicle_clean;
    INSERT INTO road_condition (road_condition_name)
    SELECT DISTINCT road_conditions FROM stg_vehicle_clean;
    INSERT INTO brake_condition (brake_condition_name)
    SELECT DISTINCT brake_condition FROM stg_vehicle_clean;
    INSERT INTO maintenance_type (maintenance_type_name)
    SELECT DISTINCT maintenance_type FROM stg_vehicle_clean;
    INSERT INTO vehicle (vehicle_id, model_id, vehicle_type_id, year_of_manufacture, load_capacity)
    SELECT s.vehicle_id, m.model_id, t.vehicle_type_id, s.year_of_manufacture, s.load_capacity
    FROM stg_vehicle_clean s JOIN vehicle_model m ON m.model_name = s.make_and_model
    JOIN vehicle_type t ON t.vehicle_type_name = s.vehicle_type;
    INSERT INTO vehicle_operation (vehicle_id, usage_hours, actual_load, route_type_id, weather_condition_id, road_condition_id, delivery_times, impact_on_efficiency)
    SELECT s.vehicle_id, s.usage_hours, s.actual_load, r.route_type_id, w.weather_condition_id, d.road_condition_id, s.delivery_times, s.impact_on_efficiency
    FROM stg_vehicle_clean s JOIN route_type r ON r.route_name = s.route_info
    JOIN weather_condition w ON w.weather_name = s.weather_conditions
    JOIN road_condition d ON d.road_condition_name = s.road_conditions;
    INSERT INTO vehicle_health (vehicle_id, engine_temperature, tire_pressure, fuel_consumption, battery_status, vibration_levels, oil_quality, brake_condition_id, predictive_score)
    SELECT s.vehicle_id, s.engine_temperature, s.tire_pressure, s.fuel_consumption, s.battery_status, s.vibration_levels, s.oil_quality, b.brake_condition_id, s.predictive_score
    FROM stg_vehicle_clean s JOIN brake_condition b ON b.brake_condition_name = s.brake_condition;
    INSERT INTO maintenance_record (vehicle_id, last_maintenance_date, maintenance_type_id, maintenance_cost, failure_history, anomalies_detected, maintenance_required, downtime_maintenance)
    SELECT s.vehicle_id, s.last_maintenance_date, m.maintenance_type_id, s.maintenance_cost, s.failure_history, s.anomalies_detected, s.maintenance_required, s.downtime_maintenance
    FROM stg_vehicle_clean s JOIN maintenance_type m ON m.maintenance_type_name = s.maintenance_type;
    SELECT COUNT(*) INTO n FROM vehicle;
    IF n <> expected THEN RAISE_APPLICATION_ERROR(-20003, 'vehicle row count mismatch'); END IF;
    SELECT COUNT(*) INTO n FROM vehicle_operation;
    IF n <> expected THEN RAISE_APPLICATION_ERROR(-20003, 'vehicle_operation row count mismatch'); END IF;
    SELECT COUNT(*) INTO n FROM vehicle_health;
    IF n <> expected THEN RAISE_APPLICATION_ERROR(-20003, 'vehicle_health row count mismatch'); END IF;
    SELECT COUNT(*) INTO n FROM maintenance_record;
    IF n <> expected THEN RAISE_APPLICATION_ERROR(-20003, 'maintenance_record row count mismatch'); END IF;
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Load committed successfully');
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO before_load;
        RAISE;
END;
/
SELECT 'VEHICLE_MODEL' AS table_name, COUNT(*) AS row_count FROM vehicle_model
UNION ALL
SELECT 'VEHICLE_TYPE' AS table_name, COUNT(*) AS row_count FROM vehicle_type
UNION ALL
SELECT 'ROUTE_TYPE' AS table_name, COUNT(*) AS row_count FROM route_type
UNION ALL
SELECT 'WEATHER_CONDITION' AS table_name, COUNT(*) AS row_count FROM weather_condition
UNION ALL
SELECT 'ROAD_CONDITION' AS table_name, COUNT(*) AS row_count FROM road_condition
UNION ALL
SELECT 'BRAKE_CONDITION' AS table_name, COUNT(*) AS row_count FROM brake_condition
UNION ALL
SELECT 'MAINTENANCE_TYPE' AS table_name, COUNT(*) AS row_count FROM maintenance_type
UNION ALL
SELECT 'VEHICLE' AS table_name, COUNT(*) AS row_count FROM vehicle
UNION ALL
SELECT 'VEHICLE_OPERATION' AS table_name, COUNT(*) AS row_count FROM vehicle_operation
UNION ALL
SELECT 'VEHICLE_HEALTH' AS table_name, COUNT(*) AS row_count FROM vehicle_health
UNION ALL
SELECT 'MAINTENANCE_RECORD' AS table_name, COUNT(*) AS row_count FROM maintenance_record;
