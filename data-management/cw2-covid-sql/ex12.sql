-- Create the new tables if they don't already exist
CREATE TABLE IF NOT EXISTS daily_deaths (
    dateRep TEXT,
    countriesAndTerritories TEXT,
    deaths INTEGER
);

CREATE TABLE IF NOT EXISTS country_info (
    countriesAndTerritories TEXT,
    geoId TEXT,
    countryterritoryCode TEXT,
    popData2020 INTEGER,
    continentExp TEXT
);

-- Populate daily_deaths from the dataset table
INSERT OR IGNORE INTO daily_deaths (dateRep, countriesAndTerritories, deaths)
SELECT DISTINCT dateRep, countriesAndTerritories, deaths
FROM dataset;

-- Populate country_info from the dataset table
INSERT OR IGNORE INTO country_info (countriesAndTerritories, geoId, countryterritoryCode, popData2020, continentExp)
SELECT DISTINCT countriesAndTerritories, geoId, countryterritoryCode, popData2020, continentExp
FROM dataset;

