
-- =====================================================
-- Name: Nise Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System
-- File: 01_create_pdb.sql
-- =====================================================

-- Create the project Pluggable Database
CREATE PLUGGABLE DATABASE c_20252ima147_nise_vehmaint_db
FILE_NAME_CONVERT = (
    'D:\LESSONS\LARP\ORADATA\XE\PDBSEED\',
    'D:\LESSONS\LARP\ORADATA\XE\C_20252IMA147_NISE_VEHMAINT_DB\'
);

-- Open the PDB
ALTER PLUGGABLE DATABASE c_20252ima147_nise_vehmaint_db OPEN;

-- Save its open state
ALTER PLUGGABLE DATABASE c_20252ima147_nise_vehmaint_db SAVE STATE;
