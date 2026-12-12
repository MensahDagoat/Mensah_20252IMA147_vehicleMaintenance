-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

CREATE OR REPLACE FUNCTION fn_get_maintenance_cost (
    p_vehicle_id IN vehicle.vehicle_id%TYPE
)
RETURN NUMBER
IS
    v_cost maintenance_record.maintenance_cost%TYPE;
BEGIN
    SELECT maintenance_cost
    INTO v_cost
    FROM maintenance_record
    WHERE vehicle_id = p_vehicle_id;

    RETURN v_cost;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20002,
            'Vehicle maintenance record not found.');
    WHEN OTHERS THEN
        RAISE;
END;
/

SHOW ERRORS FUNCTION fn_get_maintenance_cost;