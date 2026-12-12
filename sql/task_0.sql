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