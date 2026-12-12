-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

-- Business question:
-- How do recorded maintenance costs accumulate over time?

SELECT vehicle_id,
       last_maintenance_date,
       ROUND(maintenance_cost, 2) AS maintenance_cost,
       ROUND(SUM(maintenance_cost) OVER (
           ORDER BY last_maintenance_date, vehicle_id
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ), 2) AS cumulative_cost
FROM maintenance_record
ORDER BY last_maintenance_date, vehicle_id
FETCH FIRST 10 ROWS ONLY;