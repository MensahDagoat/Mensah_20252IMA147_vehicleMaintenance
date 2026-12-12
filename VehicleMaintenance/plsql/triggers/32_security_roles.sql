-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

SHOW CON_NAME;

CREATE ROLE vehmaint_employee_role;
CREATE ROLE vehmaint_reader_role;

GRANT SELECT, INSERT, UPDATE, DELETE
ON maintenance_record TO vehmaint_employee_role;

GRANT SELECT ON vehicle TO vehmaint_employee_role;

GRANT SELECT ON maintenance_record TO vehmaint_reader_role;

GRANT SELECT ON vehicle TO vehmaint_reader_role;

SELECT role, table_name, privilege
FROM role_tab_privs
WHERE role IN (
    'VEHMAINT_EMPLOYEE_ROLE',
    'VEHMAINT_READER_ROLE'
)
ORDER BY role, table_name, privilege;