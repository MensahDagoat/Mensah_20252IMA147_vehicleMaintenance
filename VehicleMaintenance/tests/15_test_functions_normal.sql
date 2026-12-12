-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

SET SERVEROUTPUT ON;
SHOW CON_NAME;

DECLARE
    v_result NUMBER;
    v_expected NUMBER;
    v_date DATE;
BEGIN
    -- Function 1: Maintenance cost
    SELECT maintenance_cost INTO v_expected
    FROM maintenance_record
    WHERE vehicle_id = 1;

    v_result := fn_get_maintenance_cost(1);

    DBMS_OUTPUT.PUT_LINE('Cost: Expected ' || v_expected
        || ', Actual ' || v_result);

    -- Function 2: Overload validation
    SELECT CASE WHEN o.actual_load > v.load_capacity
                THEN 1 ELSE 0 END
    INTO v_expected
    FROM vehicle v
    JOIN vehicle_operation o
        ON v.vehicle_id = o.vehicle_id
    WHERE v.vehicle_id = 1;

    v_result := fn_is_overloaded(1);

    DBMS_OUTPUT.PUT_LINE('Overload: Expected ' || v_expected
        || ', Actual ' || v_result);

    -- Function 3: Days since maintenance
    SELECT last_maintenance_date INTO v_date
    FROM maintenance_record
    WHERE vehicle_id = 1;

    v_result := fn_days_since_maintenance(1, v_date + 30);

    DBMS_OUTPUT.PUT_LINE('Days: Expected 30, Actual '
        || v_result);
END;
/