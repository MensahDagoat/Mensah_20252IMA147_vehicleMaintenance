-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

CREATE OR REPLACE TRIGGER trg_maintenance_restriction
FOR INSERT OR UPDATE OR DELETE ON maintenance_record
COMPOUND TRIGGER

    v_operation VARCHAR2(10);
    v_rows NUMBER := 0;

    BEFORE STATEMENT IS
    BEGIN
        IF INSERTING THEN
            v_operation := 'INSERT';
        ELSIF UPDATING THEN
            v_operation := 'UPDATE';
        ELSE
            v_operation := 'DELETE';
        END IF;

        IF fn_is_restricted_day = 1 THEN
            pr_write_audit(
                'MAINTENANCE_RECORD',
                v_operation,
                'DENIED',
                'Restricted day.'
            );

            RAISE_APPLICATION_ERROR(-20011,
                'Changes are prohibited on weekdays and public holidays.');
        ELSE
            pr_write_audit(
                'MAINTENANCE_RECORD',
                v_operation,
                'ALLOWED',
                'Operation permitted.'
            );
        END IF;
    END BEFORE STATEMENT;

    AFTER EACH ROW IS
    BEGIN
        v_rows := v_rows + 1;
    END AFTER EACH ROW;

    AFTER STATEMENT IS
    BEGIN
        DBMS_OUTPUT.PUT_LINE('Maintenance rows affected: ' || v_rows);
    END AFTER STATEMENT;

END trg_maintenance_restriction;
/

SHOW ERRORS TRIGGER trg_maintenance_restriction;