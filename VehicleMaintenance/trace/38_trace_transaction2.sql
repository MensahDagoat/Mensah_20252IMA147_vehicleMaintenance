-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

SHOW CON_NAME;

ALTER SESSION SET tracefile_identifier = 'VEHMAINT_TX2';

EXEC DBMS_SESSION.SESSION_TRACE_ENABLE(waits => TRUE, binds => FALSE);

SELECT maintenance_required,
       COUNT(*) AS total_vehicles,
       ROUND(AVG(maintenance_cost), 2) AS average_cost,
       ROUND(SUM(maintenance_cost), 2) AS total_cost
FROM maintenance_record
GROUP BY maintenance_required;

COMMIT;

EXEC DBMS_SESSION.SESSION_TRACE_DISABLE;

SELECT value AS trace_file
FROM v$diag_info
WHERE name = 'Default Trace File';