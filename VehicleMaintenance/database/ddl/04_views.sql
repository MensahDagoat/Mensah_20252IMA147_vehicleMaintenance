-- Nise Mensah | 20252IMA147 | Group C
-- Vehicle Maintenance Tracking System
-- Phase 4 - Task 6: Views
SHOW CON_NAME;

-- Reporting view: joins vehicle details and maintenance records.
CREATE OR REPLACE VIEW vw_vehicle_maintenance AS
SELECT v.vehicle_id, m.model_name, t.vehicle_type_name,
       r.last_maintenance_date, mt.maintenance_type_name,
       r.maintenance_cost, r.maintenance_required
FROM vehicle v
JOIN vehicle_model m ON m.model_id = v.model_id
JOIN vehicle_type t ON t.vehicle_type_id = v.vehicle_type_id
JOIN maintenance_record r ON r.vehicle_id = v.vehicle_id
JOIN maintenance_type mt ON mt.maintenance_type_id = r.maintenance_type_id;

-- Summary view: aggregates maintenance costs by category.
CREATE OR REPLACE VIEW vw_maintenance_summary AS
SELECT mt.maintenance_type_name, COUNT(*) AS record_count,
       SUM(r.maintenance_cost) AS total_cost,
       ROUND(AVG(r.maintenance_cost), 2) AS average_cost
FROM maintenance_record r
JOIN maintenance_type mt ON mt.maintenance_type_id = r.maintenance_type_id
GROUP BY mt.maintenance_type_name;

-- Protected view: lists vehicles requiring service without allowing DML.
CREATE OR REPLACE VIEW vw_service_required AS
SELECT vehicle_id, model_name, vehicle_type_name,
       last_maintenance_date, maintenance_type_name, maintenance_cost,
       maintenance_required
FROM vw_vehicle_maintenance
WHERE maintenance_required = 1
WITH READ ONLY;

PROMPT VIEW STATUS
SELECT object_name, status FROM user_objects
WHERE object_type = 'VIEW' AND object_name IN
('VW_VEHICLE_MAINTENANCE','VW_MAINTENANCE_SUMMARY','VW_SERVICE_REQUIRED')
ORDER BY object_name;

PROMPT REPORTING VIEW
SELECT * FROM vw_vehicle_maintenance FETCH FIRST 5 ROWS ONLY;
PROMPT SUMMARY VIEW
SELECT * FROM vw_maintenance_summary;
PROMPT PROTECTED VIEW
SELECT * FROM vw_service_required FETCH FIRST 5 ROWS ONLY;
PROMPT READ ONLY VERIFICATION
SELECT view_name, read_only FROM user_views
WHERE view_name = 'VW_SERVICE_REQUIRED';
