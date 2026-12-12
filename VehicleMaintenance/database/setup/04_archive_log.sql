```sql
-- =====================================================
-- Name: Nise Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System
-- File: 04_archive_log.sql
-- =====================================================

-- ARCHIVELOG is configured at the CDB level, not the PDB level.
-- Redo logs belong to the overall container database.
-- Individual PDBs cannot independently enable ARCHIVELOG.
-- Enabling ARCHIVELOG requires SYSDBA access and a CDB restart.

-- Recovery area configuration:
ALTER SYSTEM SET db_recovery_file_dest =
'D:\LESSONS\LARP\ORADATA\XE\FRA' SCOPE=SPFILE;

ALTER SYSTEM SET db_recovery_file_dest_size = 2G SCOPE=BOTH;

-- Enable ARCHIVELOG (local installation only):
-- SHUTDOWN IMMEDIATE;
-- STARTUP MOUNT;
-- ALTER DATABASE ARCHIVELOG;
-- ALTER DATABASE OPEN;

-- Verify:
ARCHIVE LOG LIST;

SELECT name, value
FROM v$parameter
WHERE name IN (
    'db_recovery_file_dest',
    'db_recovery_file_dest_size'
);

SELECT log_mode FROM v$database;
```