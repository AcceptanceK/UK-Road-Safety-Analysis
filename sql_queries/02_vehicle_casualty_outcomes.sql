WITH vehicle_metrics AS (
    SELECT 
        v.vehicle_type,
        COUNT(v.vehicle_reference) AS total_vehicles,
        COUNT(c.casualty_reference) AS total_casualties,
        SUM(CASE WHEN c.casualty_severity = 1 THEN 1 ELSE 0 END) AS fatal_casualties,
        SUM(CASE WHEN c.casualty_severity = 2 THEN 1 ELSE 0 END) AS serious_casualties,
        SUM(CASE WHEN c.casualty_severity IN (1, 2) THEN 1 ELSE 0 END) AS severe_casualties
    FROM collisions col
    INNER JOIN vehicles v 
        ON col.collision_index = v.collision_index
    LEFT JOIN casualties c 
        ON v.collision_index = c.collision_index 
        AND v.vehicle_reference = c.vehicle_reference
    WHERE col.collision_year = 2025
    GROUP BY v.vehicle_type
),
calculated_metrics AS (
    SELECT 
        vehicle_type,
        total_vehicles,
        total_casualties,
        fatal_casualties,
        serious_casualties,
        severe_casualties,
        ROUND(
            (severe_casualties::NUMERIC / NULLIF(total_casualties, 0)) * 100, 
            2
        ) AS severe_casualty_rate_pct,
        ROUND(
            (total_casualties::NUMERIC / NULLIF(total_vehicles, 0)) * 100, 
            2
        ) AS casualties_per_100_vehicles
    FROM vehicle_metrics
    WHERE total_vehicles >= 500 
      AND total_casualties >= 100
)
SELECT 
    vehicle_type,
    total_vehicles,
    total_casualties,
    fatal_casualties,
    serious_casualties,
    severe_casualties,
    severe_casualty_rate_pct,
    casualties_per_100_vehicles,
    DENSE_RANK() OVER (ORDER BY severe_casualty_rate_pct DESC) AS severity_rank
FROM calculated_metrics
ORDER BY severity_rank ASC
LIMIT 15;
