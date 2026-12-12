-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

SET SERVEROUTPUT ON;

SHOW USER;
SHOW CON_NAME;

-- Authorized update
UPDATE NISE_ADMIN.maintenance_record
SET maintenance_cost = 500
WHERE vehicle_id = 1;

ROLLBACK;

-- Unauthorized audit access
SELECT * FROM NISE_ADMIN.audit_log;

-- Unauthorized test date manipulation
EXEC NISE_ADMIN.pkg_test_date.set_test_date(SYSDATE);