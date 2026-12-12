-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

SHOW CON_NAME;

SELECT audit_id,
       username,
       TO_CHAR(action_time, 'YYYY-MM-DD HH24:MI:SS') AS action_time,
       table_name,
       operation,
       result,
       message
FROM audit_log
ORDER BY audit_id;

SELECT result, COUNT(*) AS total_attempts
FROM audit_log
GROUP BY result;    