-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

-- Business question:
-- Which vehicles have the highest maintenance costs?

SELECT vehicle_id,
       ROUND(maintenance_cost, 2) AS maintenance_cost,
       DENSE_RANK() OVER (
           ORDER BY maintenance_cost DESC
       ) AS cost_rank
FROM maintenance_record
ORDER BY cost_rank, vehicle_id
FETCH FIRST 10 ROWS ONLY;