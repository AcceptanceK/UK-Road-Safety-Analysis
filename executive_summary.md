# Executive Summary --- UK Road Safety Analysis (2025)

## Purpose

This project analyses 2025 police-reported personal-injury road
collisions in Great Britain to identify patterns in collision severity,
vehicle involvement and monthly trends.

The analysis uses three STATS19 tables --- collisions, vehicles and
casualties --- queried in PostgreSQL.

## Key messages

-   **Road conditions and speed limits:** Dry 60 mph roads had the
    highest severe collision rate among the analysed speed-limit and
    surface combinations, at 38.0%. Dry 30 mph roads had the highest
    severe collision count, with 9,362.
-   **Vehicle categories:** Vehicle type code 5 had the highest severe
    casualty rate in the returned categories, at 52.77%. Cars (code 9)
    accounted for the largest severe casualty count, with 15,178.
-   **Monthly patterns:** November recorded the most collisions (9,188),
    but August had the highest severe collision rate (28.7%). May
    recorded the highest number of severe collisions (2,401).

## What this means

A high number of collisions and a high proportion of severe outcomes are
different problems and should be monitored separately.

Road-safety authorities could investigate high-severity combinations on
60 mph roads, the large number of severe outcomes associated with 30 mph
roads and cars, and the elevated monthly severity rate observed in
August. Motorcycle-related casualty severity also warrants further
investigation.

These are priorities for investigation, not proof that a particular road
condition, vehicle type or month causes more severe outcomes.

## Limitations and next steps

The dataset covers reported personal-injury collisions. It does not
provide exposure measures such as traffic volume or distance travelled,
and the analysis does not establish fault or causation.

Further work should incorporate:

-   Vehicle and road-user exposure data.
-   Road type, location, junction design and actual travel speeds.
-   Driver and rider age and experience.
-   Collision responsibility and casualty role.
-   Several years of data to test whether the patterns persist.

Vehicle type codes should be checked against the official STATS19 data
dictionary before presenting category labels.
