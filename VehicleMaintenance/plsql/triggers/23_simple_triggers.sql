-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

CREATE OR REPLACE TRIGGER trg_vehicle_restriction
BEFORE INSERT OR UPDATE OR DELETE ON vehicle
DECLARE
    v_operation VARCHAR2(10);
BEGIN
    IF INSERTING THEN
        v_operation := 'INSERT';
    ELSIF UPDATING THEN
        v_operation := 'UPDATE';
    ELSE
        v_operation := 'DELETE';
    END IF;

    IF fn_is_restricted_day = 1 THEN
        pr_write_audit('VEHICLE', v_operation,
            'DENIED', 'Restricted day.');

        RAISE_APPLICATION_ERROR(-20011,
            'Changes are prohibited on weekdays and public holidays.');
    ELSE
        pr_write_audit('VEHICLE', v_operation,
            'ALLOWED', 'Operation permitted.');
    END IF;
END;
/

SHOW ERRORS TRIGGER trg_vehicle_restriction;

CREATE OR REPLACE TRIGGER trg_operation_restriction
BEFORE INSERT OR UPDATE OR DELETE ON vehicle_operation
DECLARE
    v_operation VARCHAR2(10);
BEGIN
    IF INSERTING THEN
        v_operation := 'INSERT';
    ELSIF UPDATING THEN
        v_operation := 'UPDATE';
    ELSE
        v_operation := 'DELETE';
    END IF;

    IF fn_is_restricted_day = 1 THEN
        pr_write_audit('VEHICLE_OPERATION', v_operation,
            'DENIED', 'Restricted day.');

        RAISE_APPLICATION_ERROR(-20011,
            'Changes are prohibited on weekdays and public holidays.');
    ELSE
        pr_write_audit('VEHICLE_OPERATION', v_operation,
            'ALLOWED', 'Operation permitted.');
    END IF;
END;
/

SHOW ERRORS TRIGGER trg_operation_restriction;