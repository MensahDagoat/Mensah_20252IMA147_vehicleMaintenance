-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

SET SERVEROUTPUT ON;
SHOW CON_NAME;

DECLARE
    v_original_cost NUMBER;
    v_final_cost NUMBER;
    v_old_cost NUMBER;
BEGIN
    SELECT maintenance_cost INTO v_original_cost
    FROM maintenance_record
    WHERE vehicle_id = 1;

    SAVEPOINT transaction_test;

    BEGIN
        pr_update_maintenance_cost(1, 500, v_old_cost);

        DBMS_OUTPUT.PUT_LINE('Temporary cost: 500');

        pr_update_maintenance_cost(1, -100, v_old_cost);

        RAISE_APPLICATION_ERROR(-20008,
            'Invalid cost was unexpectedly accepted.');

    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE = -20003 THEN
                DBMS_OUTPUT.PUT_LINE('Invalid transaction rejected: '
                    || SQLERRM);

                ROLLBACK TO transaction_test;
            ELSE
                ROLLBACK TO transaction_test;
                RAISE;
            END IF;
    END;

    SELECT maintenance_cost INTO v_final_cost
    FROM maintenance_record
    WHERE vehicle_id = 1;

    DBMS_OUTPUT.PUT_LINE('Original cost: ' || v_original_cost);
    DBMS_OUTPUT.PUT_LINE('Final cost: ' || v_final_cost);

    IF v_original_cost = v_final_cost THEN
        DBMS_OUTPUT.PUT_LINE('Rollback verification: PASS');
    ELSE
        RAISE_APPLICATION_ERROR(-20009,
            'Rollback verification failed.');
    END IF;

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Transaction completed safely.');
END;
/