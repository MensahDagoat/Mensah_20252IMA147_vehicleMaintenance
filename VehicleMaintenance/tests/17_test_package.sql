-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

SET SERVEROUTPUT ON;
SHOW CON_NAME;

DECLARE
    v_updated NUMBER;
    v_expected NUMBER;
    v_status NUMBER;
BEGIN
    SAVEPOINT package_test;

    -- Normal status update
    pkg_vehicle_maintenance.update_status(1, 1);

    SELECT maintenance_required INTO v_status
    FROM maintenance_record
    WHERE vehicle_id = 1;

    DBMS_OUTPUT.PUT_LINE('Status: Expected 1, Actual '
        || v_status);

    -- Boundary status update
    pkg_vehicle_maintenance.update_status(1, 0);

    SELECT maintenance_required INTO v_status
    FROM maintenance_record
    WHERE vehicle_id = 1;

    DBMS_OUTPUT.PUT_LINE('Status boundary: Expected 0, Actual '
        || v_status);

    -- Invalid status
    BEGIN
        pkg_vehicle_maintenance.update_status(1, 2);
        DBMS_OUTPUT.PUT_LINE('Invalid status: FAIL');
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE = -20001 THEN
                DBMS_OUTPUT.PUT_LINE('Invalid status: PASS '
                    || SQLERRM);
            ELSE
                RAISE;
            END IF;
    END;

    -- Normal bulk processing
    SELECT COUNT(*) INTO v_expected
    FROM vehicle_health h
    JOIN maintenance_record m
        ON h.vehicle_id = m.vehicle_id
    WHERE h.predictive_score >= 0.5
      AND m.maintenance_required = 0;

    pkg_vehicle_maintenance.bulk_flag_service(0.5, v_updated);

    DBMS_OUTPUT.PUT_LINE('Bulk update: Expected '
        || v_expected || ', Actual ' || v_updated);

    -- Boundary threshold
    pkg_vehicle_maintenance.bulk_flag_service(1, v_updated);

    DBMS_OUTPUT.PUT_LINE('Threshold boundary: Expected 0, Actual '
        || v_updated);

    -- Invalid threshold
    BEGIN
        pkg_vehicle_maintenance.bulk_flag_service(1.5, v_updated);
        DBMS_OUTPUT.PUT_LINE('Invalid threshold: FAIL');
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE = -20007 THEN
                DBMS_OUTPUT.PUT_LINE('Invalid threshold: PASS '
                    || SQLERRM);
            ELSE
                RAISE;
            END IF;
    END;

    ROLLBACK TO package_test;
    DBMS_OUTPUT.PUT_LINE('Test changes rolled back.');

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO package_test;
        RAISE;
END;
/