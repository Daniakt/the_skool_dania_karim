-- Task 1a
-- Number of applications per education area

SELECT
    "Utbildningsområde",
     COUNT(*) AS "Total applications"
FROM staging.applications
GROUP BY "Utbildningsområde"
ORDER BY "Total applications" DESC;

-- Task 1b
-- Number of granted applications per education area

SELECT
    "Utbildningsområde",
     COUNT(*) AS "Granted applications"
FROM staging.applications
WHERE "Beslut" = 'Beviljad'
GROUP BY "Utbildningsområde"
ORDER BY  "Granted applications" DESC;

-- Task 1c 
-- Number of rejected applications per education area

SELECT
    "Utbildningsområde",
     COUNT(*) AS "Rejected applications"
FROM staging.applications
WHERE "Beslut" = 'Avslag'
GROUP BY "Utbildningsområde"
ORDER BY  "Rejected applications" DESC;

-- Task 1d
-- Granted applications by education name within Data/IT

SELECT
    "Utbildningsnamn",
     COUNT(*) AS "Granted applications"
FROM staging.applications
WHERE "Utbildningsområde" = 'Data/IT'
    AND "Beslut" = 'Beviljad'
GROUP BY "Utbildningsnamn"
ORDER BY  "Granted applications" DESC;

-- Task 1e
-- Number of rejected applications by education name within Data/IT

SELECT
    "Utbildningsnamn",
     COUNT(*) AS "Rejected applications"
FROM staging.applications
WHERE "Utbildningsområde" = 'Data/IT'
    AND "Beslut" = 'Avslag'
GROUP BY "Utbildningsnamn"
ORDER BY  "Rejected applications" DESC;

-- Task 1f
-- Granted applications by provider and education name within Data/IT

SELECT
    "Utbildningsanordnare administrativ enhet",
    "Utbildningsnamn",
     COUNT(*) AS "Granted applications"
FROM staging.applications
WHERE "Utbildningsområde" = 'Data/IT'
    AND "Beslut" = 'Beviljad'
GROUP BY "Utbildningsanordnare administrativ enhet",
"Utbildningsnamn"
ORDER BY "Granted applications" DESC;

-- Task 1g
-- Top 5 counties by granted applications

SELECT
    "Län",
        COUNT(*) AS "Granted applications"
FROM staging.applications
WHERE "Beslut" = 'Beviljad'
    AND "Län" NOT LIKE '%Flera%'
GROUP BY "Län"
ORDER BY "Granted applications" DESC
LIMIT 5;

-- Task 1h
-- Percentage of distance and on-site education per education area

SELECT
    "Utbildningsområde",
    COUNT(*) AS "Total applications",
    ROUND(
        COUNT(*) FILTER (WHERE "Studieform" = 'Distans')
        * 100.0 / COUNT(*), 2
    ) AS "distance %",
    ROUND(
        COUNT(*) FILTER (WHERE "Studieform" = 'Bunden')
        * 100.0 / COUNT(*), 2
    ) AS "on site %"
    FROM staging.applications
    GROUP BY "Utbildningsområde"
    ORDER BY "Utbildningsområde";

-- Task 1i
-- Number of applications with AI in the education name

SELECT
    COUNT(*) AS "AI applications"
FROM staging.applications
WHERE regexp_matches(
    UPPER("Utbildningsnamn"),
    '\bAI\b'
);