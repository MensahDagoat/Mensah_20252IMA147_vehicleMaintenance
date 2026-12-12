-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

SHOW USER;
SHOW CON_NAME;

-- Test authorized reading
SELECT vehicle_id, maintenance_cost
FROM NISE_ADMIN.maintenance_record
WHERE vehicle_id = 1;

-- Test unauthorized modification
UPDATE NISE_ADMIN.maintenance_record
SET maintenance_cost = 500
WHERE vehicle_id = 1;

ROLLBACK;