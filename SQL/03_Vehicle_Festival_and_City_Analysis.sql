/*
PROJECT: Zomato Delivery Operations Analytics
SECTION 3: Vehicle, multiple deliveries, festival periods, and cities.

BUSINESS QUESTIONS:
1. Does vehicle condition relate to delivery time?
2. Does vehicle type relate to delivery time?
3. How does the number of multiple deliveries relate to delivery time?
4. Does the vehicle type comparison change by multiple-delivery count?
5. How do festival periods and cities compare?
*/

USE zomato_analysis;

-- 1. Delivery time by vehicle condition.
SELECT
    Vehicle_condition,
    COUNT(*) AS total_deliveries,
    AVG(`Time_taken (min)`) AS avg_time_taken,
    MIN(`Time_taken (min)`) AS min_time_taken,
    MAX(`Time_taken (min)`) AS max_time_taken
FROM deliveries
GROUP BY Vehicle_condition
ORDER BY avg_time_taken DESC;

/*
INSIGHT:
Vehicle condition 0 averaged about 30.26 minutes, compared with about
24.7 minutes for conditions 1 and 2. Confirm the dataset's definition and
meaning of the vehicle-condition codes before describing them as good/bad.
*/

-- 2. Delivery time by vehicle type.
SELECT
    Type_of_vehicle,
    COUNT(*) AS total_deliveries,
    AVG(`Time_taken (min)`) AS avg_time_taken,
    MIN(`Time_taken (min)`) AS min_time_taken,
    MAX(`Time_taken (min)`) AS max_time_taken
FROM deliveries
GROUP BY Type_of_vehicle
ORDER BY avg_time_taken DESC;

/*
INSIGHT:
Motorcycles averaged about 27.85 minutes, while electric scooters averaged
about 24.59 minutes. Distance, traffic, and delivery assignments may also
explain some of this difference; this comparison does not establish causation.
*/

-- 3. Delivery time by multiple-delivery count.
SELECT
    multiple_deliveries,
    COUNT(*) AS total_deliveries,
    AVG(`Time_taken (min)`) AS avg_time_taken,
    MIN(`Time_taken (min)`) AS min_time_taken,
    MAX(`Time_taken (min)`) AS max_time_taken
FROM deliveries
GROUP BY multiple_deliveries
ORDER BY multiple_deliveries;

/*
INSIGHT:
Average delivery time increased from about 23.14 minutes for category 0
to about 47.88 minutes for category 3. The higher-count categories have
smaller samples, so interpret their averages cautiously.
*/

-- 4. Multiple-delivery count by vehicle type.
SELECT
    multiple_deliveries,
    Type_of_vehicle,
    COUNT(*) AS total_deliveries,
    AVG(`Time_taken (min)`) AS avg_time_taken
FROM deliveries
GROUP BY multiple_deliveries, Type_of_vehicle
ORDER BY multiple_deliveries, Type_of_vehicle;

/*
INSIGHT:
Average time generally rises as the multiple-delivery category increases.
Some vehicle/count combinations have very small samples, so avoid strong
conclusions from those combinations.
*/

-- 5. Delivery time during festival and non-festival periods.
SELECT
    Festival,
    COUNT(*) AS total_deliveries,
    AVG(`Time_taken (min)`) AS avg_time_taken,
    MIN(`Time_taken (min)`) AS min_time_taken,
    MAX(`Time_taken (min)`) AS max_time_taken
FROM deliveries
GROUP BY Festival
ORDER BY avg_time_taken DESC;

/*
INSIGHT:
Festival-period deliveries averaged about 45.50 minutes versus about
26.19 minutes for non-festival deliveries. There were only 765 festival
records compared with 37,290 non-festival records. Increased demand,
traffic, or operational pressure may be contributing factors, but the
analysis shows association rather than causation.
*/

-- 6. City-wise delivery performance.
SELECT
    City,
    COUNT(*) AS total_deliveries,
    AVG(`Time_taken (min)`) AS avg_time_taken,
    MIN(`Time_taken (min)`) AS min_time_taken,
    MAX(`Time_taken (min)`) AS max_time_taken
FROM deliveries
GROUP BY City
ORDER BY avg_time_taken DESC;

/*
PORTFOLIO INSIGHT:
Semi-Urban averaged about 49.67 minutes, Metropolitian about 27.44 minutes,
and Urban about 23.26 minutes. Semi-Urban had only 138 records, compared
with 29,321 Metropolitian records. Interpret the Semi-Urban average cautiously.

BUSINESS RECOMMENDATION:
Investigate distance, road conditions, traffic, and delivery-partner
availability in Semi-Urban areas.
*/
