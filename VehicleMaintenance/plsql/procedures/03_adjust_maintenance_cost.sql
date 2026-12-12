-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

CREATE OR REPLACE PROCEDURE pr_adjust_maintenance_cost (
    p_vehicle_id IN vehicle.vehicle_id%TYPE,
    p_adjustment IN OUT maintenance_record.maintenance_cost%TYPE
)
IS
    v_old_cost maintenance_record.maintenance_cost%TYPE;
    v_new_cost maintenance_record.maintenance_cost%TYPE;
    e_invalid_adjustment EXCEPTION;
BEGIN
    IF p_adjustment IS NULL THEN
        RAISE e_invalid_adjustment;
    END IF;

    SELECT maintenance_cost
    INTO v_old_cost
    FROM maintenance_record
    WHERE vehicle_id = p_vehicle_id
    FOR UPDATE;

    v_new_cost := v_old_cost + p_adjustment;

    IF v_new_cost < 0 THEN
        RAISE e_invalid_adjustment;
    END IF;

    UPDATE maintenance_record
    SET maintenance_cost = v_new_cost
    WHERE vehicle_id = p_vehicle_id;

    p_adjustment := v_new_cost;

EXCEPTION
    WHEN e_invalid_adjustment THEN
        RAISE_APPLICATION_ERROR(-20004,
            'Invalid maintenance cost adjustment.');
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20002,
            'Vehicle maintenance record not found.');
    WHEN OTHERS THEN
        RAISE;
END;
/

SHOW ERRORS PROCEDURE pr_adjust_maintenance_cost;