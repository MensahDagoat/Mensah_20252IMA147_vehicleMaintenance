-- Nise Mensah | 20252IMA147 | Group C
-- Vehicle Maintenance Tracking System
SHOW CON_NAME;
SET LINESIZE 180
SET PAGESIZE 100
-- Compare the same query before and after creating the composite index.
PROMPT BEFORE INDEX
EXPLAIN PLAN SET STATEMENT_ID = 'VM_BEFORE' FOR
SELECT maintenance_required, last_maintenance_date FROM maintenance_record
WHERE maintenance_required = 1 AND last_maintenance_date >= DATE '2023-01-01';
SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY('PLAN_TABLE','VM_BEFORE','BASIC +PREDICATE'));
-- FK indexes support joins and parent-key deletion checks.
CREATE INDEX idx_vehicle_model_id ON vehicle(model_id) TABLESPACE VEHMAINT_IDX;
CREATE INDEX idx_vehicle_type_id ON vehicle(vehicle_type_id) TABLESPACE VEHMAINT_IDX;
CREATE INDEX idx_operation_route_type_id ON vehicle_operation(route_type_id) TABLESPACE VEHMAINT_IDX;
CREATE INDEX idx_operation_weather_id ON vehicle_operation(weather_condition_id) TABLESPACE VEHMAINT_IDX;
CREATE INDEX idx_operation_road_id ON vehicle_operation(road_condition_id) TABLESPACE VEHMAINT_IDX;
CREATE INDEX idx_health_brake_id ON vehicle_health(brake_condition_id) TABLESPACE VEHMAINT_IDX;
CREATE INDEX idx_record_maintenance_type ON maintenance_record(maintenance_type_id) TABLESPACE VEHMAINT_IDX;
-- The remaining three vehicle_id FKs already have PK or UNIQUE indexes.
-- Composite index supports maintenance status and date filtering.
CREATE INDEX idx_record_status_date ON maintenance_record(maintenance_required,last_maintenance_date) TABLESPACE VEHMAINT_IDX;
-- Function-based index supports case-insensitive model searches.
CREATE INDEX idx_model_upper_name ON vehicle_model(UPPER(model_name)) TABLESPACE VEHMAINT_IDX;
PROMPT AFTER INDEX
EXPLAIN PLAN SET STATEMENT_ID = 'VM_AFTER' FOR
SELECT maintenance_required, last_maintenance_date FROM maintenance_record
WHERE maintenance_required = 1 AND last_maintenance_date >= DATE '2023-01-01';
SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY('PLAN_TABLE','VM_AFTER','BASIC +PREDICATE'));
COLUMN index_name FORMAT A42
COLUMN table_name FORMAT A24
COLUMN tablespace_name FORMAT A18
SELECT index_name, table_name, tablespace_name, status FROM user_indexes ORDER BY table_name,index_name;
