-- Retrieve the number of cases by date for the United Kingdom, ordered by date
SELECT 
    dateRep, 
    cases
FROM dataset
WHERE countriesAndTerritories = 'United_Kingdom'
ORDER BY dateRep ASC;

