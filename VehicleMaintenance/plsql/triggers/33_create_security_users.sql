-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

SHOW CON_NAME;

SET VERIFY OFF;

ACCEPT emp_pwd CHAR PROMPT 'Enter employee password: ' HIDE
ACCEPT reader_pwd CHAR PROMPT 'Enter reader password: ' HIDE

CREATE USER vehmaint_employee
IDENTIFIED BY "&emp_pwd";

CREATE USER vehmaint_reader
IDENTIFIED BY "&reader_pwd";

GRANT CREATE SESSION TO vehmaint_employee;
GRANT CREATE SESSION TO vehmaint_reader;

GRANT vehmaint_employee_role TO vehmaint_employee;
GRANT vehmaint_reader_role TO vehmaint_reader;

UNDEFINE emp_pwd
UNDEFINE reader_pwd

SELECT grantee, granted_role
FROM dba_role_privs
WHERE grantee IN (
    'VEHMAINT_EMPLOYEE',
    'VEHMAINT_READER'
);