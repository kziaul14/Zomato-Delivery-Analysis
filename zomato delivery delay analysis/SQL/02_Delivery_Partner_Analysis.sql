/*
PROJECT: Zomato Delivery Operations Analytics
SECTION 2: Delivery partner analysis.

BUSINESS QUESTIONS:
1. Which delivery partners have the highest/lowest average delivery times?
2. How do traffic and weather relate to one partner's delivery times?
3. How does one partner compare with the overall dataset average?
*/

USE zomato_analysis;

-- 1. Partner-level performance summary.
-- The minimum of 50 deliveries reduces (but does not eliminate) small-sample effects.
SELECT
    Delivery_person_ID,
    COUNT(*) AS total_deliveries,
    AVG(`Time_taken (min)`) AS avg_time_taken,
    AVG(distance_km) AS avg_distance_km,
    MIN(`Time_taken (min)`) AS min_time_taken,
    MAX(`Time_taken (min)`) AS max_time_taken
FROM deliveries
GROUP BY Delivery_person_ID
HAVING COUNT(*) >= 50
ORDER BY avg_time_taken DESC;

/*
PORTFOLIO INSIGHT:
Among partners meeting the 50-delivery threshold, CHENRES03DEL01 had the
highest average delivery time (about 31.31 minutes), while MUMRES12DEL02
had the lowest (about 22.77 minutes). These averages should not be treated
as a direct performance score because routes, traffic, weather, and assigned
delivery counts may differ.
*/

-- 2. Traffic breakdown for the selected delivery partner.
SELECT
    Road_traffic_density,
    COUNT(*) AS total_deliveries,
    AVG(`Time_taken (min)`) AS avg_time_taken
FROM deliveries
WHERE Delivery_person_ID = 'CHENRES03DEL01'
GROUP BY Road_traffic_density
ORDER BY avg_time_taken DESC;

-- 3. Weather breakdown for the selected delivery partner.
SELECT
    Weather_conditions,
    COUNT(*) AS total_deliveries,
    AVG(`Time_taken (min)`) AS avg_time_taken
FROM deliveries
WHERE Delivery_person_ID = 'CHENRES03DEL01'
GROUP BY Weather_conditions
ORDER BY avg_time_taken DESC;

-- 4. Compare the selected partner's average with the overall average.
SELECT
    (
        SELECT AVG(`Time_taken (min)`)
        FROM deliveries
        WHERE Delivery_person_ID = 'CHENRES03DEL01'
    ) AS partner_avg_time,
    (
        SELECT AVG(`Time_taken (min)`)
        FROM deliveries
    ) AS overall_avg_time;

/*
PORTFOLIO INSIGHT:
CHENRES03DEL01 averaged about 31.31 minutes compared with the overall
dataset average of about 26.58 minutes (approximately 17.8% higher).
Investigate delivery distance, traffic, weather, and assignment mix before
drawing conclusions about the partner's performance.
*/
