-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

SHOW CON_NAME;

SELECT 'Weekday' AS test_case,
       fn_is_restricted_day(DATE '2026-12-14') AS result,
       1 AS expected
FROM dual
UNION ALL
SELECT 'Weekend',
       fn_is_restricted_day(DATE '2026-12-13'),
       0
FROM dual
UNION ALL
SELECT 'Public Holiday',
       fn_is_restricted_day(DATE '2027-01-02'),
       1
FROM dual;