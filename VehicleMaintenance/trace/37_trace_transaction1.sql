-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

SHOW CON_NAME;

ALTER SESSION SET tracefile_identifier = 'VEHMAINT_TX1';

EXEC DBMS_SESSION.SESSION_TRACE_ENABLE(waits => TRUE, binds => FALSE);

SELECT vehicle_id, maintenance_cost
FROM maintenance_record
WHERE vehicle_id = 1;

COMMIT;

EXEC DBMS_SESSION.SESSION_TRACE_DISABLE;

SELECT value AS trace_file
FROM v$diag_info
WHERE name = 'Default Trace File';