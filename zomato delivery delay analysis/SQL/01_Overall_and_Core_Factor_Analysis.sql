/*
PROJECT: Zomato Delivery Operations Analytics
SECTION 1: Overall delivery performance and core factors.

BUSINESS QUESTIONS:
1. What is the overall delivery performance?
2. How does road traffic density relate to delivery time?
3. How do weather conditions relate to delivery time?
4. How does delivery distance relate to delivery time?
5. How does time of day relate to delivery time?
*/

USE zomato_analysis;

-- 1. Overall delivery performance.
SELECT
    COUNT(*) AS total_deliveries,
    AVG(`Time_taken (min)`) AS avg_time_taken,
    MIN(`Time_taken (min)`) AS min_time_taken,
    MAX(`Time_taken (min)`) AS max_time_taken,
    SUM(distance_km) AS total_distance_km
FROM deliveries;

/*
INSIGHT:
The query establishes baseline delivery volume, average/minimum/maximum
delivery time, and total calculated distance. Use the actual query output
when documenting the final project.
*/

-- 2. Delivery time by road traffic density.
SELECT
    Road_traffic_density,
    COUNT(*) AS total_deliveries,
    AVG(`Time_taken (min)`) AS avg_time_taken,
    MIN(`Time_taken (min)`) AS min_time_taken,
    MAX(`Time_taken (min)`) AS max_time_taken,
    SUM(distance_km) AS total_distance_km
FROM deliveries
GROUP BY Road_traffic_density
ORDER BY avg_time_taken DESC;

/*
PORTFOLIO INSIGHT:
Jam traffic recorded the highest average delivery time (about 31.40 minutes),
while Low traffic recorded the lowest (about 21.51 minutes), a difference
of about 9.89 minutes. This is an association, not proof of causation.
*/

-- 3. Delivery time by weather condition.
SELECT
    Weather_conditions,
    COUNT(*) AS total_deliveries,
    AVG(`Time_taken (min)`) AS avg_time_taken,
    MIN(`Time_taken (min)`) AS min_time_taken,
    MAX(`Time_taken (min)`) AS max_time_taken
FROM deliveries
GROUP BY Weather_conditions
ORDER BY avg_time_taken DESC;

/*
PORTFOLIO INSIGHT:
Fog recorded the highest average delivery time (about 29.22 minutes),
while Sunny conditions recorded the lowest (about 22.18 minutes).
The difference is about 7.04 minutes. This is an association, not causation.
*/

-- 4. Delivery time by distance tier.
-- The Medium label is deliberately trimmed (no trailing space).
SELECT
    CASE
        WHEN distance_km IS NULL THEN 'Unknown'
        WHEN distance_km < 5 THEN 'Short'
        WHEN distance_km <= 10 THEN 'Medium'
        ELSE 'Long'
    END AS distance_tier,
    COUNT(*) AS total_deliveries,
    AVG(`Time_taken (min)`) AS avg_time_taken,
    AVG(distance_km) AS avg_distance_km,
    MIN(`Time_taken (min)`) AS min_time_taken,
    MAX(`Time_taken (min)`) AS max_time_taken
FROM deliveries
GROUP BY distance_tier
ORDER BY avg_time_taken DESC;

/*
PORTFOLIO INSIGHT:
Long-distance tier deliveries averaged about 30.05 minutes, compared with
about 22.43 minutes for Short deliveries. However, the previously calculated
Long-tier average distance was about 54.68 km, which is unusually high.
Validate latitude/longitude values and investigate distance outliers before
making strong claims about the effect of distance.
*/

-- 5. Delivery time by time of day.
-- NULL, blank, or unparseable order times are classified as Unknown.
SELECT
    CASE
        WHEN STR_TO_DATE(NULLIF(TRIM(Time_Orderd), ''), '%H:%i') IS NULL
            THEN 'Unknown'
        WHEN HOUR(STR_TO_DATE(NULLIF(TRIM(Time_Orderd), ''), '%H:%i')) BETWEEN 6 AND 11
            THEN 'Morning'
        WHEN HOUR(STR_TO_DATE(NULLIF(TRIM(Time_Orderd), ''), '%H:%i')) BETWEEN 12 AND 16
            THEN 'Afternoon'
        WHEN HOUR(STR_TO_DATE(NULLIF(TRIM(Time_Orderd), ''), '%H:%i')) BETWEEN 17 AND 20
            THEN 'Evening'
        ELSE 'Night'
    END AS time_period,
    COUNT(*) AS total_deliveries,
    AVG(`Time_taken (min)`) AS avg_time_taken,
    AVG(distance_km) AS avg_distance_km,
    MIN(`Time_taken (min)`) AS min_time_taken,
    MAX(`Time_taken (min)`) AS max_time_taken
FROM deliveries
GROUP BY time_period
ORDER BY avg_time_taken DESC;

/*
PORTFOLIO INSIGHT:
Evening deliveries averaged about 29.51 minutes, while Morning deliveries
averaged about 21.69 minutes. Evening and Night together accounted for
approximately 75.9% of deliveries in the earlier analysis.
Consider evening delivery-partner availability and time-sensitive ETA
adjustments. This is an association, not proof of causation.
*/
