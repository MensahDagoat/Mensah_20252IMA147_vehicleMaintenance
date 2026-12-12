-- Nise Mensah | 20252IMA147 | Group C
-- Vehicle Maintenance Tracking System
-- Run in NISE_ADMIN_PDB, with autocommit disabled.
SHOW CON_NAME;
SET AUTOCOMMIT OFF
WHENEVER SQLERROR CONTINUE NONE
SAVEPOINT constraint_tests;
INSERT INTO vehicle_model (model_id, model_name) VALUES (-901, 'TEST_MODEL');
INSERT INTO vehicle_type (vehicle_type_id, vehicle_type_name) VALUES (-901, 'TEST_TYPE');
INSERT INTO maintenance_type (maintenance_type_id, maintenance_type_name) VALUES (-901, 'TEST_MAINTENANCE');
INSERT INTO vehicle VALUES (-901, -901, -901, 2020, 10);
PROMPT PRIMARY KEY TEST - expected ORA-00001
INSERT INTO vehicle_model (model_id, model_name) VALUES (-901, 'TEST_OTHER_MODEL');
PROMPT UNIQUE TEST - expected ORA-00001
INSERT INTO vehicle_model (model_id, model_name) VALUES (-902, 'TEST_MODEL');
PROMPT NOT NULL TEST - expected ORA-01400
INSERT INTO vehicle_model (model_id, model_name) VALUES (-903, NULL);
PROMPT FOREIGN KEY TEST - expected ORA-02291
INSERT INTO vehicle VALUES (-902, -999, -901, 2020, 10);
PROMPT CHECK TEST - expected ORA-02290
INSERT INTO vehicle VALUES (-903, -901, -901, 2020, -10);
PROMPT DEFAULT TEST - expected ANOMALIES_DETECTED = 0
INSERT INTO maintenance_record (maintenance_record_id, vehicle_id, last_maintenance_date, maintenance_type_id, maintenance_cost, failure_history, maintenance_required, downtime_maintenance)
VALUES (-901, -901, DATE '2026-01-01', -901, 100, 0, 1, 2);
SELECT maintenance_record_id, anomalies_detected FROM maintenance_record WHERE maintenance_record_id = -901;
ROLLBACK TO constraint_tests;
PROMPT CLEANUP - expected 0
SELECT COUNT(*) AS test_rows_remaining FROM vehicle_model WHERE model_id IN (-901,-902,-903);
SELECT constraint_name, constraint_type, table_name, status, validated FROM user_constraints ORDER BY table_name, constraint_name;
