-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

CREATE OR REPLACE FUNCTION fn_secure_model_search (
    p_model_name IN VARCHAR2
)
RETURN NUMBER
IS
    v_count NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO v_count
    FROM vehicle_model
    WHERE model_name = p_model_name;

    RETURN v_count;
EXCEPTION
    WHEN OTHERS THEN
        RAISE;
END;
/

SHOW ERRORS FUNCTION fn_secure_model_search;

SHOW CON_NAME;

SELECT fn_secure_model_search('Ford F-150')
AS normal_search
FROM dual;

SELECT fn_secure_model_search(''' OR ''1''=''1')
AS injection_attempt
FROM dual;