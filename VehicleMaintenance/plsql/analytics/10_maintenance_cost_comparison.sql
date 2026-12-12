-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

-- Business question:
-- How do maintenance costs differ between consecutive
-- records ordered by maintenance date?

SELECT vehicle_id,
       last_maintenance_date,
       ROUND(maintenance_cost, 2) AS current_cost,
       ROUND(LAG(maintenance_cost) OVER (
           ORDER BY last_maintenance_date, vehicle_id
       ), 2) AS previous_cost,
       ROUND(maintenance_cost - LAG(maintenance_cost) OVER (
           ORDER BY last_maintenance_date, vehicle_id
       ), 2) AS cost_difference
FROM maintenance_record
ORDER BY last_maintenance_date, vehicle_id
FETCH FIRST 10 ROWS ONLY;