-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

CREATE OR REPLACE PROCEDURE pr_update_maintenance_cost (
    p_vehicle_id IN vehicle.vehicle_id%TYPE,
    p_new_cost IN maintenance_record.maintenance_cost%TYPE,
    p_old_cost OUT maintenance_record.maintenance_cost%TYPE
)
IS
    e_invalid_cost EXCEPTION;
BEGIN
    IF p_new_cost IS NULL OR p_new_cost < 0 THEN
        RAISE e_invalid_cost;
    END IF;

    SELECT maintenance_cost
    INTO p_old_cost
    FROM maintenance_record
    WHERE vehicle_id = p_vehicle_id
    FOR UPDATE;

    UPDATE maintenance_record
    SET maintenance_cost = p_new_cost
    WHERE vehicle_id = p_vehicle_id;

EXCEPTION
    WHEN e_invalid_cost THEN
        RAISE_APPLICATION_ERROR(-20003,
            'Maintenance cost cannot be negative or null.');
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20002,
            'Vehicle maintenance record not found.');
    WHEN OTHERS THEN
        RAISE;
END;
/

SHOW ERRORS PROCEDURE pr_update_maintenance_cost;