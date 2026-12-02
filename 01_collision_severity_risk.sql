WITH combos AS (
    SELECT
        speed_limit,
        road_surface_conditions,
        COUNT(DISTINCT collision_index)                                        AS total_collisions,
        COUNT(DISTINCT collision_index) FILTER (WHERE collision_severity = 1)  AS fatal_collisions,
        COUNT(DISTINCT collision_index) FILTER (WHERE collision_severity = 2)  AS serious_collisions
    FROM collisions
    WHERE collision_year = 2025
      AND speed_limit IN (20, 30, 40, 50, 60, 70)
      AND road_surface_conditions BETWEEN 1 AND 5
    GROUP BY speed_limit, road_surface_conditions
    HAVING COUNT(DISTINCT collision_index) >= 100
),
metrics AS (
    SELECT
        speed_limit,
        road_surface_conditions,
        total_collisions,
        fatal_collisions,
        serious_collisions,
        fatal_collisions + serious_collisions AS severe_collisions,
        ROUND(
            100.0 * (fatal_collisions + serious_collisions) / total_collisions,
            1
        ) AS severe_collision_rate_pct
    FROM combos
)
SELECT
    speed_limit,
    road_surface_conditions,
    total_collisions,
    fatal_collisions,
    serious_collisions,
    severe_collisions,
    severe_collision_rate_pct,
    DENSE_RANK() OVER (ORDER BY severe_collision_rate_pct DESC) AS risk_rank
FROM metrics
ORDER BY risk_rank, total_collisions DESC, speed_limit, road_surface_conditions
LIMIT 15;