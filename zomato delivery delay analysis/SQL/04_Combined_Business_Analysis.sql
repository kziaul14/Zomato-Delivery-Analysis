/*
PROJECT: Zomato Delivery Operations Analytics
SECTION 4: Combined factor analysis.

BUSINESS QUESTIONS:
1. How do traffic and weather combinations relate to delivery time?
2. How do distance tiers and time periods combine?
*/

USE zomato_analysis;

-- 1. Traffic density crossed with weather condition.
SELECT
    Road_traffic_density,
    Weather_conditions,
    COUNT(*) AS total_deliveries,
    AVG(`Time_taken (min)`) AS avg_time_taken
FROM deliveries
GROUP BY Road_traffic_density, Weather_conditions
ORDER BY avg_time_taken DESC;

/*
PORTFOLIO INSIGHT:
Jam traffic with Fog averaged about 36.88 minutes; Jam with Cloudy weather
averaged about 36.67 minutes. Medium traffic with Sunny weather averaged
about 20.49 minutes. The difference between the highest and lowest
combinations was about 16.39 minutes.

BUSINESS RECOMMENDATION:
Consider adjusting ETAs and allocating additional delivery partners during
congested periods, particularly when visibility is poor.
These findings show association, not causation.
*/

-- 2. Distance tier crossed with time of day.
-- Blank or unparseable order times are grouped as Unknown.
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
    CASE
        WHEN distance_km IS NULL THEN 'Unknown'
        WHEN distance_km < 5 THEN 'Short'
        WHEN distance_km <= 10 THEN 'Medium'
        ELSE 'Long'
    END AS distance_tier,
    COUNT(*) AS total_deliveries,
    AVG(`Time_taken (min)`) AS avg_time_taken
FROM deliveries
GROUP BY time_period, distance_tier
ORDER BY avg_time_taken DESC;

/*
PORTFOLIO INSIGHT:
Evening + Long deliveries averaged about 31.89 minutes (9,258 deliveries).
Night + Long averaged about 28.08 minutes. Morning + Short averaged about
21.69 minutes. Some Morning/ Afternoon + Long combinations had very few
records, so avoid strong conclusions from those small groups.

DATA QUALITY NOTE:
The earlier Long distance tier average was unusually high (about 54.68 km).
Validate coordinate-derived distances and outliers before relying on distance
comparisons in the final dashboard.
*/
