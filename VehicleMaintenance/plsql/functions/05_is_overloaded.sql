-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

CREATE OR REPLACE FUNCTION fn_is_overloaded (
    p_vehicle_id IN vehicle.vehicle_id%TYPE
)
RETURN NUMBER
IS
    v_capacity vehicle.load_capacity%TYPE;
    v_actual_load vehicle_operation.actual_load%TYPE;
BEGIN
    SELECT v.load_capacity, o.actual_load
    INTO v_capacity, v_actual_load
    FROM vehicle v
    JOIN vehicle_operation o
        ON v.vehicle_id = o.vehicle_id
    WHERE v.vehicle_id = p_vehicle_id;

    IF v_actual_load > v_capacity THEN
        RETURN 1;
    ELSE
        RETURN 0;
    END IF;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20005,
            'Vehicle operation record not found.');
    WHEN OTHERS THEN
        RAISE;
END;
/

SHOW ERRORS FUNCTION fn_is_overloaded;