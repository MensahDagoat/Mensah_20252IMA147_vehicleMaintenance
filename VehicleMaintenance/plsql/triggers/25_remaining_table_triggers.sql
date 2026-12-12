-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

SET SERVEROUTPUT ON;

BEGIN
    FOR t IN (
        SELECT table_name
        FROM user_tables
        WHERE table_name IN (
            'VEHICLE_MODEL',
            'VEHICLE_TYPE',
            'ROUTE_TYPE',
            'WEATHER_CONDITION',
            'ROAD_CONDITION',
            'BRAKE_CONDITION',
            'MAINTENANCE_TYPE',
            'VEHICLE_HEALTH'
        )
    ) LOOP
        EXECUTE IMMEDIATE
            'CREATE OR REPLACE TRIGGER trg_guard_' || t.table_name ||
            ' BEFORE INSERT OR UPDATE OR DELETE ON ' || t.table_name ||
            q'[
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
                    pr_write_audit(]' || '''' || t.table_name || '''' ||
                    q'[, v_operation, 'DENIED', 'Restricted day.');

                    RAISE_APPLICATION_ERROR(-20011,
                        'Changes are prohibited on weekdays and public holidays.');
                ELSE
                    pr_write_audit(]' || '''' || t.table_name || '''' ||
                    q'[, v_operation, 'ALLOWED', 'Operation permitted.');
                END IF;
            END;]';

        DBMS_OUTPUT.PUT_LINE('Trigger created: ' || t.table_name);
    END LOOP;
END;
/

SHOW CON_NAME;

SELECT trigger_name, table_name, status
FROM user_triggers
ORDER BY table_name;

SELECT object_name, status
FROM user_objects
WHERE object_type = 'TRIGGER'
ORDER BY object_name;