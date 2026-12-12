-- Task 2a - Window functions
-- Fråga: Vilka beviljade utbildningar inom Data/IT har flest beviljade utbildningsplatser?
-- Frågan är intressant eftersom man kan använda svaret vid planering av framtida utbildningar.

-- Rank granted Data/IT applications by number of granted places

SELECT 
    "Utbildningsnamn",
    "Beviljade platser totalt",
    RANK() OVER (
        ORDER BY "Beviljade platser totalt" DESC
    ) AS "Education rank"
FROM staging.applications
WHERE "Utbildningsområde" = 'Data/IT'
    AND "Beslut" = 'Beviljad'
ORDER BY "Education rank";

-- Task 2b - Set operations
-- Fråga: Vilka utbildningsnamn inom Data/IT finns med i både beviljade och avslagna ansökningar?
-- Kan vara bra för skolan att veta och titta vidare på varför det är så.

-- Education names with granted and rejected applications

SELECT "Utbildningsnamn"
FROM staging.applications
WHERE "Utbildningsområde" = 'Data/IT'
    AND "Beslut" = 'Beviljad'

INTERSECT

SELECT "Utbildningsnamn"
FROM staging.applications
WHERE "Utbildningsområde" = 'Data/IT'
    AND "Beslut" = 'Avslag';


-- Task 2c - Regex functions
-- Fråga: Hur många beviljade ansökningar har Python i utbildningsnamnet?
-- Kan vara bra att veta för att planera framtida utbildningar inom Python.

-- Number of granted applications containing Python

SELECT
    COUNT(*) AS "Python applications"
FROM staging.applications
WHERE "Beslut" ='Beviljad'
    AND regexp_matches(
        UPPER("Utbildningsnamn"),
        'PYTHON'
    );