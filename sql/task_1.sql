-- Task 1a
-- Number of applications per education area

SELECT
    "Utbildningsområde",
     COUNT(*) AS total_applications
FROM staging.applications
GROUP BY "Utbildningsområde"
ORDER BY total_applications DESC;

-- Task 1b
-- Number of granted applications per education area

SELECT
    "Utbildningsområde",
     COUNT(*) AS granted_applications
FROM staging.applications
WHERE "Beslut" = 'Beviljad'
GROUP BY "Utbildningsområde"
ORDER BY  granted_applications DESC;

-- Task 1c 
-- Number of rejected applications per education area

SELECT
    "Utbildningsområde",
     COUNT(*) AS rejected_applications
FROM staging.applications
WHERE "Beslut" = 'Avslag'
GROUP BY "Utbildningsområde"
ORDER BY  rejected_applications DESC;

-- Task 1d
-- Granted applications by education name within Data/IT

SELECT
    "Utbildningsnamn",
     COUNT(*) AS granted_applications
FROM staging.applications
WHERE "Utbildningsområde" = 'Data/IT'
    AND "Beslut" = 'Beviljad'
GROUP BY "Utbildningsnamn"
ORDER BY  granted_applications DESC;

-- Task 1e
-- Number of rejected applications by education name within Data/IT

SELECT
    "Utbildningsnamn",
     COUNT(*) AS rejected_applications
FROM staging.applications
WHERE "Utbildningsområde" = 'Data/IT'
    AND "Beslut" = 'Avslag'
GROUP BY "Utbildningsnamn"
ORDER BY  rejected_applications DESC;
