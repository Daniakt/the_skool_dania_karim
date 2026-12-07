-- Task 2a - Window functions
-- Fråga: Vilka beviljade utbildningar inom Data/IT har flest beviljade utbildningsplatser?
-- Frågan är intressant eftersom man kan använda svaret vid planering av framtida utbildningar.

-- Rank granted Data/IT applications by number of granted places

SELECT 
    "Utbildningsnamn",
    "Beviljade platser totalt",
    RANK() OVER (
        ORDER BY "Beviljade platser totalt" DESC
    ) AS education_rank
FROM staging.applications
WHERE "Utbildningsområde" = 'Data/IT'
    AND "Beslut" = 'Beviljad'
ORDER BY education_rank;

