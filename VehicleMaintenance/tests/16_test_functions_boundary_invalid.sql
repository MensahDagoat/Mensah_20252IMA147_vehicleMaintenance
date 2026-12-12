-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

SET SERVEROUTPUT ON;
SHOW CON_NAME;

DECLARE
    v_result NUMBER;
    v_date DATE;
BEGIN
    SAVEPOINT function_test;

    -- Boundary: zero maintenance cost
    UPDATE maintenance_record
    SET maintenance_cost = 0
    WHERE vehicle_id = 1;

    v_result := fn_get_maintenance_cost(1);

    DBMS_OUTPUT.PUT_LINE('Cost boundary: Expected 0, Actual '
        || v_result);

    -- Boundary: load equals capacity
    UPDATE vehicle_operation
    SET actual_load = (
        SELECT load_capacity FROM vehicle
        WHERE vehicle_id = 1
    )
    WHERE vehicle_id = 1;

    v_result := fn_is_overloaded(1);

    DBMS_OUTPUT.PUT_LINE('Overload boundary: Expected 0, Actual '
        || v_result);

    -- Boundary: same maintenance date
    SELECT last_maintenance_date INTO v_date
    FROM maintenance_record
    WHERE vehicle_id = 1;

    v_result := fn_days_since_maintenance(1, v_date);

    DBMS_OUTPUT.PUT_LINE('Days boundary: Expected 0, Actual '
        || v_result);

    -- Invalid vehicle for cost function
    BEGIN
        v_result := fn_get_maintenance_cost(-999999);
        DBMS_OUTPUT.PUT_LINE('Invalid cost lookup: FAIL');
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE = -20002 THEN
                DBMS_OUTPUT.PUT_LINE('Invalid cost lookup: PASS '
                    || SQLERRM);
            ELSE
                RAISE;
            END IF;
    END;

    -- Invalid vehicle for overload function
    BEGIN
        v_result := fn_is_overloaded(-999999);
        DBMS_OUTPUT.PUT_LINE('Invalid overload lookup: FAIL');
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE = -20005 THEN
                DBMS_OUTPUT.PUT_LINE('Invalid overload lookup: PASS '
                    || SQLERRM);
            ELSE
                RAISE;
            END IF;
    END;

    -- Invalid reference date
    BEGIN
        v_result := fn_days_since_maintenance(1, v_date - 1);
        DBMS_OUTPUT.PUT_LINE('Invalid date: FAIL');
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE = -20006 THEN
                DBMS_OUTPUT.PUT_LINE('Invalid date: PASS '
                    || SQLERRM);
            ELSE
                RAISE;
            END IF;
    END;

    ROLLBACK TO function_test;
    DBMS_OUTPUT.PUT_LINE('Test changes rolled back.');

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO function_test;
        RAISE;
END;
/