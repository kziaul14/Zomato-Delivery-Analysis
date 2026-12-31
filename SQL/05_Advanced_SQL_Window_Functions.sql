/*
PROJECT: Zomato Delivery Operations Analytics
SECTION 5: Advanced SQL practice and business analysis.

CONCEPTS:
CTEs, DENSE_RANK(), ROW_NUMBER(), PARTITION BY, running totals,
top-N filtering, joins, and city benchmarks.
*/

USE zomato_analysis;

-- Q10.1: Rank traffic categories by average delivery time.
WITH traffic_analysis AS (
    SELECT
        Road_traffic_density,
        AVG(`Time_taken (min)`) AS avg_time_taken
    FROM deliveries
    GROUP BY Road_traffic_density
)
SELECT
    Road_traffic_density,
    avg_time_taken,
    DENSE_RANK() OVER (
        ORDER BY avg_time_taken DESC
    ) AS ranking
FROM traffic_analysis;

-- Q10.2: Assign a unique row number to traffic categories.
WITH traffic_analysis AS (
    SELECT
        Road_traffic_density,
        AVG(`Time_taken (min)`) AS avg_time_taken
    FROM deliveries
    GROUP BY Road_traffic_density
)
SELECT
    Road_traffic_density,
    avg_time_taken,
    ROW_NUMBER() OVER (
        ORDER BY avg_time_taken DESC, Road_traffic_density
    ) AS row_num
FROM traffic_analysis;

-- Q10.3: Rank delivery partners by average time separately within each city.
WITH partner_city_analysis AS (
    SELECT
        City,
        Delivery_person_ID,
        COUNT(*) AS total_deliveries,
        AVG(`Time_taken (min)`) AS avg_time_taken
    FROM deliveries
    GROUP BY City, Delivery_person_ID
)
SELECT
    City,
    Delivery_person_ID,
    total_deliveries,
    avg_time_taken,
    DENSE_RANK() OVER (
        PARTITION BY City
        ORDER BY avg_time_taken DESC
    ) AS ranking
FROM partner_city_analysis
ORDER BY City, ranking, Delivery_person_ID;

-- Q10.4: Running total of delivery time ordered by ID.
SELECT
    ID,
    `Time_taken (min)`,
    SUM(`Time_taken (min)`) OVER (
        ORDER BY ID
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total_time
FROM deliveries
ORDER BY ID;

-- Q10.5: Top three delivery-partner delivery-count ranks in each city.
-- DENSE_RANK can return more than three rows per city when ranks are tied.
WITH partner_delivery_counts AS (
    SELECT
        City,
        Delivery_person_ID,
        COUNT(*) AS total_deliveries
    FROM deliveries
    GROUP BY City, Delivery_person_ID
),
ranked_partners AS (
    SELECT
        City,
        Delivery_person_ID,
        total_deliveries,
        DENSE_RANK() OVER (
            PARTITION BY City
            ORDER BY total_deliveries DESC
        ) AS ranking
    FROM partner_delivery_counts
)
SELECT
    City,
    Delivery_person_ID,
    total_deliveries,
    ranking
FROM ranked_partners
WHERE ranking <= 3
ORDER BY City, ranking, Delivery_person_ID;

/*
Q10.5 PORTFOLIO INSIGHT:
Metropolitian had the highest partner delivery count (52), Urban's highest
was 21, and Semi-Urban's highest was 2. Semi-Urban contains only 138 total
deliveries, so its partner rankings are based on a much smaller sample.
Do not interpret low counts as evidence of poor partner performance.
*/

-- Q10.6: Find partners whose average delivery time exceeds their city average.
WITH city_analysis AS (
    SELECT
        City,
        AVG(`Time_taken (min)`) AS city_avg_time
    FROM deliveries
    GROUP BY City
),
partner_analysis AS (
    SELECT
        City,
        Delivery_person_ID,
        COUNT(*) AS total_deliveries,
        AVG(`Time_taken (min)`) AS partner_avg_time
    FROM deliveries
    GROUP BY City, Delivery_person_ID
)
SELECT
    p.City,
    p.Delivery_person_ID,
    p.total_deliveries,
    p.partner_avg_time,
    c.city_avg_time
FROM partner_analysis AS p
JOIN city_analysis AS c
    ON p.City = c.City
WHERE p.partner_avg_time > c.city_avg_time
ORDER BY p.City, p.partner_avg_time DESC;

/*
Q10.6 PORTFOLIO INSIGHT:
Several delivery partners have average delivery times above their city
benchmarks. This is a screening result, not proof of poor performance.
Compare distance, traffic, weather, and multiple-delivery assignments
before making performance-related decisions.
*/

-- Q10.7: Rank cities by average delivery time, requiring at least 100 deliveries.
WITH city_analysis AS (
    SELECT
        City,
        COUNT(*) AS total_deliveries,
        AVG(`Time_taken (min)`) AS avg_time_taken
    FROM deliveries
    GROUP BY City
    HAVING COUNT(*) >= 100
),
ranked_cities AS (
    SELECT
        City,
        total_deliveries,
        avg_time_taken,
        DENSE_RANK() OVER (
            ORDER BY avg_time_taken DESC
        ) AS ranking
    FROM city_analysis
)
SELECT
    City,
    total_deliveries,
    avg_time_taken,
    ranking
FROM ranked_cities
WHERE ranking <= 3
ORDER BY ranking;

/*
Q10.7 PORTFOLIO INSIGHT:
Semi-Urban averaged about 49.67 minutes (138 deliveries), Metropolitian
about 27.44 minutes (29,321 deliveries), and Urban about 23.26 minutes
(8,596 deliveries). Interpret the Semi-Urban result cautiously because
its sample is much smaller.
*/
