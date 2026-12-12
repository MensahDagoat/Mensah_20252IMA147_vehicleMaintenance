
-- =====================================================
-- Name: Nise Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System
-- File: 02_create_user.sql
-- =====================================================

-- Create the PDB administrator
CREATE USER nise_admin
IDENTIFIED BY "Nise";

-- Grant administrator privileges
GRANT DBA TO nise_admin;

-- Connect as NISE_ADMIN using the PDB service name
-- Service: c_20252ima147_nise_vehmaint_db

-- Verify administrator account
SELECT username, account_status
FROM dba_users
WHERE username = 'NISE_ADMIN';

-- Verify granted roles
SELECT grantee, granted_role
FROM dba_role_privs
WHERE grantee = 'NISE_ADMIN';
