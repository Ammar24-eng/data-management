-- Retrieve the number of cases and deaths by date for each country, ordered by country and date
SELECT 
    countriesAndTerritories,
    dateRep,
    cases,
    deaths
FROM dataset
ORDER BY countriesAndTerritories ASC, dateRep ASC;

