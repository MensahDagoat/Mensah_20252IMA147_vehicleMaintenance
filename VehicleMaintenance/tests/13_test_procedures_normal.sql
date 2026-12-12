-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

SET SERVEROUTPUT ON;
SHOW CON_NAME;

DECLARE
    v_old_cost NUMBER;
    v_adjustment NUMBER := 50;
    v_cost NUMBER;
    v_status NUMBER;
BEGIN
    SAVEPOINT procedure_test;

    -- Test Procedure 1
    pr_update_maintenance_status(1, 1);

    SELECT maintenance_required INTO v_status
    FROM maintenance_record
    WHERE vehicle_id = 1;

    DBMS_OUTPUT.PUT_LINE('Procedure 1: Expected 1, Actual '
        || v_status);

    -- Test Procedure 2
    pr_update_maintenance_cost(1, 500, v_old_cost);

    SELECT maintenance_cost INTO v_cost
    FROM maintenance_record
    WHERE vehicle_id = 1;

    DBMS_OUTPUT.PUT_LINE('Procedure 2: Expected 500, Actual '
        || v_cost);
    DBMS_OUTPUT.PUT_LINE('Previous cost: ' || v_old_cost);

    -- Test Procedure 3
    pr_adjust_maintenance_cost(1, v_adjustment);

    SELECT maintenance_cost INTO v_cost
    FROM maintenance_record
    WHERE vehicle_id = 1;

    DBMS_OUTPUT.PUT_LINE('Procedure 3: Expected 550, Actual '
        || v_cost);
    DBMS_OUTPUT.PUT_LINE('Returned cost: ' || v_adjustment);

    ROLLBACK TO procedure_test;
    DBMS_OUTPUT.PUT_LINE('Test changes rolled back.');

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO procedure_test;
        RAISE;
END;
/