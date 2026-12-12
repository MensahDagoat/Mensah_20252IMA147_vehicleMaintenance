-- Nise Mensah | 20252IMA147 | Group C
-- Vehicle Maintenance Tracking System
-- Run in NISE_ADMIN_PDB before dataset import.
SHOW CON_NAME;
SET AUTOCOMMIT OFF
WHENEVER SQLERROR CONTINUE NONE
SAVEPOINT delete_tests;
INSERT INTO vehicle_model VALUES (-911, 'TEST_MODEL');
INSERT INTO vehicle_type VALUES (-911, 'TEST_TYPE');
INSERT INTO route_type VALUES (-911, 'TEST_ROUTE');
INSERT INTO weather_condition VALUES (-911, 'TEST_WEATHER');
INSERT INTO road_condition VALUES (-911, 'TEST_ROAD');
INSERT INTO brake_condition VALUES (-911, 'TEST_BRAKE');
INSERT INTO vehicle VALUES (-911, -911, -911, 2020, 10);
INSERT INTO vehicle_operation VALUES (-911, 100, 5, -911, -911, -911, 30, 0.2);
INSERT INTO vehicle_health VALUES (-911, 120, 35, 10, 80, 2, 80, -911, 0.5);
PROMPT SET NULL TEST - expected health row remains with NULL brake ID
DELETE FROM brake_condition WHERE brake_condition_id = -911;
SELECT vehicle_id, NVL(TO_CHAR(brake_condition_id), 'NULL') AS brake_id FROM vehicle_health WHERE vehicle_id = -911;
PROMPT NO ACTION TEST - expected ORA-02292
DELETE FROM vehicle_model WHERE model_id = -911;
SELECT COUNT(*) AS parent_remaining FROM vehicle_model WHERE model_id = -911;
SELECT COUNT(*) AS child_remaining FROM vehicle WHERE vehicle_id = -911;
PROMPT CASCADE TEST - expected both child counts = 0
SELECT COUNT(*) AS operation_before FROM vehicle_operation WHERE vehicle_id = -911;
SELECT COUNT(*) AS health_before FROM vehicle_health WHERE vehicle_id = -911;
DELETE FROM vehicle WHERE vehicle_id = -911;
SELECT COUNT(*) AS operation_after FROM vehicle_operation WHERE vehicle_id = -911;
SELECT COUNT(*) AS health_after FROM vehicle_health WHERE vehicle_id = -911;
ROLLBACK TO delete_tests;
PROMPT CLEANUP - expected 0
SELECT COUNT(*) AS test_rows_remaining FROM vehicle_model WHERE model_id = -911;
