-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

CREATE OR REPLACE PACKAGE pkg_test_date AS
    PROCEDURE set_test_date(p_date IN DATE);
    PROCEDURE reset_test_date;
    FUNCTION get_effective_date RETURN DATE;
END pkg_test_date;
/

CREATE OR REPLACE PACKAGE BODY pkg_test_date AS

    v_test_date DATE;

    PROCEDURE set_test_date(p_date IN DATE) IS
    BEGIN
        v_test_date := p_date;
    END;

    PROCEDURE reset_test_date IS
    BEGIN
        v_test_date := NULL;
    END;

    FUNCTION get_effective_date RETURN DATE IS
    BEGIN
        RETURN NVL(v_test_date, SYSDATE);
    END;

END pkg_test_date;
/

SHOW ERRORS PACKAGE pkg_test_date;
SHOW ERRORS PACKAGE BODY pkg_test_date;