-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

SET SERVEROUTPUT ON;
SHOW CON_NAME;

DECLARE
    v_old_cost NUMBER;
    v_adjustment NUMBER := 0;
    v_status NUMBER;
BEGIN
    SAVEPOINT boundary_test;

    -- Boundary test: status 0
    pr_update_maintenance_status(1, 0);

    SELECT maintenance_required INTO v_status
    FROM maintenance_record
    WHERE vehicle_id = 1;

    DBMS_OUTPUT.PUT_LINE('Status boundary: Expected 0, Actual '
        || v_status);

    -- Boundary test: zero cost
    pr_update_maintenance_cost(1, 0, v_old_cost);

    -- Boundary test: zero adjustment
    pr_adjust_maintenance_cost(1, v_adjustment);

    DBMS_OUTPUT.PUT_LINE('Cost boundary: Expected 0, Actual '
        || v_adjustment);

    -- Invalid status
    BEGIN
        pr_update_maintenance_status(1, 2);
        DBMS_OUTPUT.PUT_LINE('Invalid status: FAIL');
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE = -20001 THEN
                DBMS_OUTPUT.PUT_LINE('Invalid status: PASS ' || SQLERRM);
            ELSE
                RAISE;
            END IF;
    END;

    -- Invalid cost
    BEGIN
        pr_update_maintenance_cost(1, -100, v_old_cost);
        DBMS_OUTPUT.PUT_LINE('Invalid cost: FAIL');
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE = -20003 THEN
                DBMS_OUTPUT.PUT_LINE('Invalid cost: PASS ' || SQLERRM);
            ELSE
                RAISE;
            END IF;
    END;

    -- Invalid adjustment
    BEGIN
        v_adjustment := -50;
        pr_adjust_maintenance_cost(1, v_adjustment);
        DBMS_OUTPUT.PUT_LINE('Invalid adjustment: FAIL');
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE = -20004 THEN
                DBMS_OUTPUT.PUT_LINE('Invalid adjustment: PASS ' || SQLERRM);
            ELSE
                RAISE;
            END IF;
    END;

    ROLLBACK TO boundary_test;
    DBMS_OUTPUT.PUT_LINE('Test changes rolled back.');

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO boundary_test;
        RAISE;
END;
/