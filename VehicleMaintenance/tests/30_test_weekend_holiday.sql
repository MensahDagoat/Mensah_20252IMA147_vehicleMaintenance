-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

SET SERVEROUTPUT ON;
SHOW CON_NAME;

-- Weekend test
EXEC pkg_test_date.set_test_date(DATE '2026-12-13');

BEGIN
    INSERT INTO vehicle_model (model_name)
    VALUES ('Phase6 Weekend Test');

    DBMS_OUTPUT.PUT_LINE('Weekend INSERT: ALLOWED - PASS');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Weekend INSERT: FAIL - ' || SQLERRM);
END;
/

ROLLBACK;

-- Public holiday test
EXEC pkg_test_date.set_test_date(DATE '2027-01-02');

BEGIN
    INSERT INTO vehicle_model (model_name)
    VALUES ('Phase6 Holiday Test');

    DBMS_OUTPUT.PUT_LINE('Holiday INSERT: FAIL');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Holiday INSERT: ' || SQLERRM);
END;
/

ROLLBACK;

EXEC pkg_test_date.reset_test_date;