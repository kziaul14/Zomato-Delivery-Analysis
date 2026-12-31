/*
PROJECT: Zomato Delivery Operations Analytics
PURPOSE: Database setup, table inspection, and initial data checks.

HOW TO USE:
1. Confirm that the database and deliveries table already exist.
2. Run this file first.
3. The LOAD DATA example is optional and intentionally commented out.
*/

USE zomato_analysis;

-- Optional: enable local file loading if your MySQL setup permits it.
-- Run only if you need to import the cleaned CSV and understand the
-- security implications of LOCAL INFILE in your environment.
-- SET GLOBAL local_infile = 1;

-- Optional CSV import template. Update the path and line ending for your system.
-- LOAD DATA LOCAL INFILE 'D:/zomato delivery analysis/datasets/Zomato_Dataset_cleaned.csv'
-- INTO TABLE deliveries
-- FIELDS TERMINATED BY ','
-- ENCLOSED BY '"'
-- LINES TERMINATED BY '\\r\\n'
-- IGNORE 1 ROWS;

-- Inspect all rows (use cautiously on large tables).
SELECT *
FROM deliveries;

-- Preview a small sample.
SELECT *
FROM deliveries
LIMIT 10;

-- Total number of records.
SELECT COUNT(*) AS total_records
FROM deliveries;

-- Inspect table structure and column names.
DESCRIBE deliveries;
