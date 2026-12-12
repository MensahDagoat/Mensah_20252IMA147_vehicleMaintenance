-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

CREATE OR REPLACE FUNCTION fn_days_since_maintenance (
    p_vehicle_id IN vehicle.vehicle_id%TYPE,
    p_as_of_date IN DATE DEFAULT TRUNC(SYSDATE)
)
RETURN NUMBER
IS
    v_last_date maintenance_record.last_maintenance_date%TYPE;
    e_invalid_date EXCEPTION;
BEGIN
    SELECT last_maintenance_date
    INTO v_last_date
    FROM maintenance_record
    WHERE vehicle_id = p_vehicle_id;

    IF p_as_of_date IS NULL OR
       TRUNC(p_as_of_date) < TRUNC(v_last_date) THEN
        RAISE e_invalid_date;
    END IF;

    RETURN TRUNC(p_as_of_date) - TRUNC(v_last_date);

EXCEPTION
    WHEN e_invalid_date THEN
        RAISE_APPLICATION_ERROR(-20006,
            'Invalid reference date.');
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20002,
            'Vehicle maintenance record not found.');
    WHEN OTHERS THEN
        RAISE;
END;
/

SHOW ERRORS FUNCTION fn_days_since_maintenance;