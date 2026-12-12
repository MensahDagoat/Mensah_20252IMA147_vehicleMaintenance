```sql
-- =====================================================
-- Name: Nise Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System
-- File: 05_verify.sql
-- =====================================================

-- 1. Verify PDB status (run from CDB$ROOT)
ALTER SESSION SET CONTAINER = CDB$ROOT;

SELECT name, open_mode, restricted
FROM v$pdbs
WHERE name = 'C_20252IMA147_NISE_VEHMAINT_DB';

-- 2. Verify administrator tablespaces
ALTER SESSION SET CONTAINER =
C_20252IMA147_NISE_VEHMAINT_DB;

SELECT username, default_tablespace, temporary_tablespace
FROM dba_users
WHERE username = 'NISE_ADMIN';

-- 3. Verify data and index tablespaces
SELECT tablespace_name,
       bytes / 1024 / 1024 AS size_mb,
       autoextensible,
       increment_by * 8 / 1024 AS next_mb,
       maxbytes / 1024 / 1024 AS max_size_mb
FROM dba_data_files
WHERE tablespace_name IN ('VEHMAINT_DATA', 'VEHMAINT_IDX');

-- 4. Verify temporary tablespace
SELECT tablespace_name,
       bytes / 1024 / 1024 AS size_mb,
       autoextensible,
       increment_by * 8 / 1024 AS next_mb,
       maxbytes / 1024 / 1024 AS max_size_mb
FROM dba_temp_files
WHERE tablespace_name = 'VEHMAINT_TEMP';

-- 5. Verify HTTPS port
SELECT DBMS_XDB_CONFIG.GETHTTPSPORT() AS HTTPS_PORT
FROM dual;

-- 6. Verify ARCHIVELOG mode (CDB-level)
ALTER SESSION SET CONTAINER = CDB$ROOT;

SELECT log_mode
FROM v$database;
```