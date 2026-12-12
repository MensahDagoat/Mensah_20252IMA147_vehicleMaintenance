
-- =====================================================
-- Name: Nise Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System
-- File: 03_tablespaces.sql
-- =====================================================

-- Create data tablespace
CREATE TABLESPACE vehmaint_data
DATAFILE 'D:\LESSONS\LARP\ORADATA\XE\C_20252IMA147_NISE_VEHMAINT_DB\VEHMAINT_DATA01.DBF'
SIZE 100M
AUTOEXTEND ON NEXT 10M MAXSIZE 1G;

-- Create index tablespace
CREATE TABLESPACE vehmaint_idx
DATAFILE 'D:\LESSONS\LARP\ORADATA\XE\C_20252IMA147_NISE_VEHMAINT_DB\VEHMAINT_IDX01.DBF'
SIZE 50M
AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

-- Create temporary tablespace
CREATE TEMPORARY TABLESPACE vehmaint_temp
TEMPFILE 'D:\LESSONS\LARP\ORADATA\XE\C_20252IMA147_NISE_VEHMAINT_DB\VEHMAINT_TEMP01.DBF'
SIZE 50M
AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

-- Set default and temporary tablespaces
ALTER USER nise_admin DEFAULT TABLESPACE vehmaint_data;
ALTER USER nise_admin TEMPORARY TABLESPACE vehmaint_temp;

-- Grant unlimited quota
ALTER USER nise_admin QUOTA UNLIMITED ON vehmaint_data;
ALTER USER nise_admin QUOTA UNLIMITED ON vehmaint_idx;
