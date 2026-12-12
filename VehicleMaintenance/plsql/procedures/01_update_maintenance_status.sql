-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

CREATE OR REPLACE PROCEDURE pr_update_maintenance_status (
    p_vehicle_id IN vehicle.vehicle_id%TYPE,
    p_status IN maintenance_record.maintenance_required%TYPE
)
IS
    e_invalid_status EXCEPTION;
BEGIN
    IF p_status IS NULL OR p_status NOT IN (0, 1) THEN
        RAISE e_invalid_status;
    END IF;

    UPDATE maintenance_record
    SET maintenance_required = p_status
    WHERE vehicle_id = p_vehicle_id;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE NO_DATA_FOUND;
    END IF;

EXCEPTION
    WHEN e_invalid_status THEN
        RAISE_APPLICATION_ERROR(-20001,
            'Maintenance status must be 0 or 1.');
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20002,
            'Vehicle maintenance record not found.');
    WHEN OTHERS THEN
        RAISE;
END;
/

SHOW ERRORS PROCEDURE pr_update_maintenance_status; 