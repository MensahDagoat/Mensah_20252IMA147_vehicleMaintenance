-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

CREATE OR REPLACE PACKAGE BODY pkg_vehicle_maintenance AS

    -- Private validation procedure
    PROCEDURE validate_threshold (
        p_threshold IN NUMBER
    )
    IS
        e_invalid_threshold EXCEPTION;
    BEGIN
        IF p_threshold IS NULL OR
           p_threshold < 0 OR p_threshold > 1 THEN
            RAISE e_invalid_threshold;
        END IF;
    EXCEPTION
        WHEN e_invalid_threshold THEN
            RAISE_APPLICATION_ERROR(-20007,
                'Threshold must be between 0 and 1.');
        WHEN OTHERS THEN
            RAISE;
    END validate_threshold;

    -- Update individual vehicle status
    PROCEDURE update_status (
        p_vehicle_id IN vehicle.vehicle_id%TYPE,
        p_status IN maintenance_record.maintenance_required%TYPE
    )
    IS
    BEGIN
        pr_update_maintenance_status(p_vehicle_id, p_status);
    EXCEPTION
        WHEN OTHERS THEN
            RAISE;
    END update_status;

    -- Bulk maintenance status update
    PROCEDURE bulk_flag_service (
        p_threshold IN vehicle_health.predictive_score%TYPE,
        p_updated OUT NUMBER
    )
    IS
        CURSOR cur_vehicles IS
            SELECT h.vehicle_id
            FROM vehicle_health h
            JOIN maintenance_record m
                ON h.vehicle_id = m.vehicle_id
            WHERE h.predictive_score >= p_threshold
              AND m.maintenance_required = 0;

        TYPE t_vehicle_ids IS TABLE OF vehicle.vehicle_id%TYPE;
        v_ids t_vehicle_ids;
    BEGIN
        SAVEPOINT bulk_service_start;

        validate_threshold(p_threshold);
        p_updated := 0;

        OPEN cur_vehicles;

        LOOP
            FETCH cur_vehicles
            BULK COLLECT INTO v_ids LIMIT 500;

            EXIT WHEN v_ids.COUNT = 0;

            FORALL i IN 1..v_ids.COUNT
                UPDATE maintenance_record
                SET maintenance_required = 1
                WHERE vehicle_id = v_ids(i)
                  AND maintenance_required = 0;

            p_updated := p_updated + SQL%ROWCOUNT;
        END LOOP;

        CLOSE cur_vehicles;

    EXCEPTION
        WHEN OTHERS THEN
            IF cur_vehicles%ISOPEN THEN
                CLOSE cur_vehicles;
            END IF;

            ROLLBACK TO bulk_service_start;
            RAISE;
    END bulk_flag_service;

END pkg_vehicle_maintenance;
/

SHOW ERRORS PACKAGE BODY pkg_vehicle_maintenance;