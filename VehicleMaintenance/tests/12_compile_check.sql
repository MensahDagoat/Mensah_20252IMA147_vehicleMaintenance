-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

SHOW CON_NAME;

SELECT object_name, object_type, status
FROM user_objects
WHERE object_type IN (
    'PROCEDURE', 'FUNCTION', 'PACKAGE', 'PACKAGE BODY'
)
ORDER BY object_type, object_name;

SELECT name, type, line, text
FROM user_errors;