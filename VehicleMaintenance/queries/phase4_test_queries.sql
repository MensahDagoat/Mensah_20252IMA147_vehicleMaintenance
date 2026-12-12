-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System
-- Phase 4: Reporting and test queries

SHOW CON_NAME;

-- 1. JOIN: Vehicle model and maintenance cost
SELECT v.vehicle_id, m.model_name, r.maintenance_cost
FROM vehicle v
JOIN vehicle_model m ON m.model_id = v.model_id
JOIN maintenance_record r ON r.vehicle_id = v.vehicle_id
ORDER BY v.vehicle_id
FETCH FIRST 5 ROWS ONLY;

-- 2. GROUP BY: Maintenance status and average cost
SELECT maintenance_required, COUNT(*) AS total,
       ROUND(AVG(maintenance_cost), 2) AS avg_cost
FROM maintenance_record
GROUP BY maintenance_required;

-- 3. Subquery: Vehicles with above-average maintenance costs
SELECT vehicle_id, maintenance_cost
FROM maintenance_record
WHERE maintenance_cost > (SELECT AVG(maintenance_cost) FROM maintenance_record)
ORDER BY vehicle_id
FETCH FIRST 5 ROWS ONLY;

-- 4. Reporting view
SELECT vehicle_id, maintenance_cost
FROM vw_vehicle_maintenance
FETCH FIRST 5 ROWS ONLY;

-- 5. Summary view
SELECT * FROM vw_maintenance_summary;

-- 6. Protected view
SELECT vehicle_id, maintenance_required
FROM vw_service_required
FETCH FIRST 5 ROWS ONLY;
