-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

CREATE OR REPLACE PACKAGE pkg_vehicle_maintenance AS

    PROCEDURE update_status (
        p_vehicle_id IN vehicle.vehicle_id%TYPE,
        p_status IN maintenance_record.maintenance_required%TYPE
    );

    PROCEDURE bulk_flag_service (
        p_threshold IN vehicle_health.predictive_score%TYPE,
        p_updated OUT NUMBER
    );

END pkg_vehicle_maintenance;
/

SHOW ERRORS PACKAGE pkg_vehicle_maintenance;