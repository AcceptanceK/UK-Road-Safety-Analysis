WITH dated AS (
    SELECT
        c.collision_index,
        c.collision_severity,
        DATE_TRUNC('month', TO_DATE(c."date", 'DD/MM/YYYY'))::date AS collision_month
    FROM collisions c
    WHERE c.collision_year = 2025
),
monthly AS (
    SELECT
        collision_month,
        COUNT(DISTINCT collision_index)                                        AS total_collisions,
        COUNT(DISTINCT collision_index) FILTER (WHERE collision_severity = 1)  AS fatal_collisions,
        COUNT(DISTINCT collision_index) FILTER (WHERE collision_severity = 2)  AS serious_collisions
    FROM dated
    GROUP BY collision_month
),
metrics AS (
    SELECT
        collision_month,
        total_collisions,
        fatal_collisions,
        serious_collisions,
        fatal_collisions + serious_collisions AS severe_collisions,
        100.0 * (fatal_collisions + serious_collisions)
              / NULLIF(total_collisions, 0)   AS severe_rate
    FROM monthly
)
SELECT
    collision_month,
    total_collisions,
    fatal_collisions,
    serious_collisions,
    severe_collisions,
    ROUND(severe_rate, 1)                           AS severe_collision_rate_pct,
    DENSE_RANK() OVER (ORDER BY severe_rate DESC)   AS severity_rank
FROM metrics
ORDER BY severity_rank, collision_month;