-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

SET SERVEROUTPUT ON;
SHOW CON_NAME;

EXEC pkg_test_date.set_test_date(DATE '2026-12-14');

BEGIN
    INSERT INTO vehicle_model (model_name)
    VALUES ('Phase6 Test Model');

    DBMS_OUTPUT.PUT_LINE('INSERT: FAIL');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('INSERT: ' || SQLERRM);
END;
/

BEGIN
    UPDATE maintenance_record
    SET maintenance_cost = 500
    WHERE vehicle_id = 1;

    DBMS_OUTPUT.PUT_LINE('UPDATE: FAIL');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('UPDATE: ' || SQLERRM);
END;
/

BEGIN
    DELETE FROM maintenance_record
    WHERE vehicle_id = 1;

    DBMS_OUTPUT.PUT_LINE('DELETE: FAIL');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('DELETE: ' || SQLERRM);
END;
/

ROLLBACK;

EXEC pkg_test_date.reset_test_date;