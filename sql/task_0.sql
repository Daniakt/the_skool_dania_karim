-- Install and load the Excel extension
INSTALL excel;
LOAD excel;

-- Create Schema
CREATE SCHEMA IF NOT EXISTS staging;

-- Create table from excel file
CREATE TABLE IF NOT EXISTS staging.applications AS (
    SELECT *
    FROM read_xlsx(
    'data/myh_2025.xlsx',
    sheet = 'Tabell 3',
    range = 'A7:AB1191',
    header = true
    )
);

-- Preview the imported data
SELECT *
FROM staging.applications
LIMIT 5;

-- Check the column names and datatypes
DESC staging.applications;

-- Count the number of applications
SELECT COUNT(*) AS total_applications
FROM staging.applications;

-- Check application decisions
SELECT
    "Beslut",
    COUNT(*) AS total_applications
FROM staging.applications
GROUP BY "Beslut";

-- Check study formats
SELECT
    "Studieform",
    COUNT(*) AS total_applications
FROM staging.applications
GROUP BY "Studieform";

-- Check for duplicate application numbers
SELECT
    "Diarienummer",
    COUNT(*) AS total_rows
FROM staging.applications
GROUP BY "Diarienummer"
HAVING total_rows > 1;