# UK Road Safety Analysis — 2025

## Project overview

This project analyses police-reported personal-injury road collisions in Great Britain during 2025, using the UK Department for Transport's STATS19 data.

The analysis uses PostgreSQL to explore three areas:

1. Collision severity across speed limits and road-surface conditions.
2. Vehicle involvement and linked casualty outcomes.
3. Monthly collision trends and severity patterns.

The aim is to turn collision data into practical findings that can help road-safety authorities identify areas for further investigation and prioritisation.

## Data source

The data comes from the UK Department for Transport's road safety open data, which publishes the STATS19 collision, vehicle and casualty files.

**Source:** [Road Safety Open Data — GOV.UK](https://www.gov.uk/government/statistical-data-sets/road-safety-open-data)

The source page also provides the official data guide and the code lookups used to interpret fields such as vehicle type, road surface and severity.

## Dataset

The project uses three related tables:

| Table | Records | Purpose |
|---|---:|---|
| `collisions` | 101,525 | Collision-level details, including date, severity, speed limit and road conditions |
| `vehicles` | 183,948 | Vehicles involved in each collision |
| `casualties` | 127,883 | Casualties linked to collisions and vehicle references |

### Data validation

The imported data was checked before analysis:

- No vehicles were found without a matching collision.
- No casualties were found without a matching collision.
- No duplicate `(collision_index, vehicle_reference)` keys were found in `vehicles`.
- No duplicate `(collision_index, casualty_reference)` keys were found in `casualties`.

The vehicle-to-casualty analysis joins on both `collision_index` and `vehicle_reference`. Unique vehicle keys are counted to prevent vehicle totals from being inflated when a vehicle is linked to multiple casualties.

### Key definitions

- **Severe collision:** a collision classified as fatal (code 1) or serious (code 2).
- **Severe casualty:** a casualty classified as fatal or serious.
- **Question 1 filters:** valid speed limits (20, 30, 40, 50, 60, 70 mph), road-surface codes 1–5, and combinations with at least 100 collisions. The results show the top 15 combinations by severe collision rate.

## Tools and techniques

- PostgreSQL
- DBeaver
- SQL

SQL techniques used include:

- `SELECT`, `WHERE`, `GROUP BY` and aggregate functions
- `COUNT(DISTINCT ...)` and aggregate `FILTER`
- Common Table Expressions (CTEs)
- `CASE` and conditional calculations
- Date conversion and `DATE_TRUNC()`
- `NULLIF()` to protect rate calculations
- Window functions, including `DENSE_RANK()`
- Multi-table joins

## Business questions and project files

| # | Business question | SQL query | CSV results |
|---|---|---|---|
| 01 | Which speed-limit and road-surface combinations have the highest proportions of fatal or serious collisions? | [View SQL](sql_queries/01_collision_severity_risk.sql) | [View results](results/01_collision_severity_risk.csv) |
| 02 | Which vehicle categories are associated with the highest numbers and proportions of fatal or serious casualties? | [View SQL](sql_queries/02_vehicle_casualty_outcomes.sql) | [View results](results/02_vehicle_casualty_outcomes.csv) |
| 03 | How do collision volumes and severe collision rates vary by month? | [View SQL](sql_queries/03_monthly_collision_trends.sql) | [View results](results/03_monthly_collision_trends.csv) |

## Key findings

**1. Collision severity and road conditions:** Dry 60 mph roads had the highest severe collision rate among the analysed combinations: **38.0%** (3,239 severe collisions out of 8,514). Dry 30 mph roads had the largest severe collision count among the returned combinations: **9,362** out of 37,580 collisions, a 24.9% rate.

**2. Vehicle involvement and casualty outcomes:** Vehicle type code 5 had the highest severe casualty rate in the returned categories, at **52.77%**. Cars (code 9) had the largest severe casualty count, with **15,178**.

**3. Monthly trends:** November had the highest collision volume (**9,188**), while August had the highest severe collision rate (**28.7%**). May had the highest severe collision count (**2,401**).

See the [full business findings](business_insights/key_findings.md) and [executive summary](business_insights/executive_summary.md).

## Main takeaway

The analysis shows why road-safety decisions should consider both the number of collisions and the proportion resulting in fatal or serious outcomes. High-volume categories can contribute the largest number of severe casualties, while other categories or road conditions can have substantially higher severity rates.

## Important limitations

These results describe police-reported personal-injury collisions and the casualties linked to them. They do not measure collision risk per journey, vehicle, or mile travelled.

The analysis does not establish fault or causation. Exposure data, road characteristics, actual travel speeds, location details, rider and driver characteristics, and multiple years of data would be needed to investigate the patterns further.

For vehicle analysis, a casualty linked to a vehicle reference is not necessarily an occupant of that vehicle. Vehicle codes should be interpreted using the official STATS19 data dictionary.

## Repository structure

```text
├── README.md
├── business_insights/
│   ├── executive_summary.md
│   └── key_findings.md
├── results/
│   ├── 01_collision_severity_risk.csv
│   ├── 02_vehicle_casualty_outcomes.csv
│   └── 03_monthly_collision_trends.csv
└── sql_queries/
    ├── 01_collision_severity_risk.sql
    ├── 02_vehicle_casualty_outcomes.sql
    └── 03_monthly_collision_trends.sql
```
