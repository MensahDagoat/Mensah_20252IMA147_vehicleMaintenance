-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

CREATE OR REPLACE FUNCTION fn_is_restricted_day (
    p_date IN DATE DEFAULT SYSDATE
)
RETURN NUMBER
IS
    v_holiday_count NUMBER;
    v_day NUMBER;
BEGIN
    IF p_date IS NULL THEN
        RAISE_APPLICATION_ERROR(-20010,
            'Date cannot be null.');
    END IF;

    -- Check public holidays
    SELECT COUNT(*)
    INTO v_holiday_count
    FROM holidays
    WHERE holiday_date = TRUNC(p_date);

    IF v_holiday_count > 0 THEN
        RETURN 1;
    END IF;

    -- Monday = 0, Sunday = 6
    v_day := TRUNC(p_date) - TRUNC(p_date, 'IW');

    IF v_day BETWEEN 0 AND 4 THEN
        RETURN 1;
    END IF;

    RETURN 0;

EXCEPTION
    WHEN OTHERS THEN
        RAISE;
END;
/

SHOW ERRORS FUNCTION fn_is_restricted_day;