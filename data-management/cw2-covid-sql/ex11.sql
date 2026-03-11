-- ex11.sql

-- Drop existing indexes
DROP INDEX IF EXISTS idx_countries_country_code;
DROP INDEX IF EXISTS idx_reports_date_rep;
DROP INDEX IF EXISTS idx_reports_country_id;

-- Drop existing tables
DROP TABLE IF EXISTS reports;
DROP TABLE IF EXISTS countries;

-- Create countries table
CREATE TABLE countries (
    country_id INTEGER PRIMARY KEY AUTOINCREMENT,
    country_name TEXT NOT NULL,
    geo_id TEXT NOT NULL,
    country_code TEXT NOT NULL,
    population_2020 INTEGER,
    continent TEXT NOT NULL
);

-- Create reports table
CREATE TABLE reports (
    report_id INTEGER PRIMARY KEY AUTOINCREMENT,
    date_rep DATE NOT NULL,
    deaths INTEGER,
    country_id INTEGER NOT NULL,
    FOREIGN KEY (country_id) REFERENCES countries(country_id)
);

-- Create indexes
CREATE INDEX idx_countries_country_code ON countries(country_code);
CREATE INDEX idx_reports_date_rep ON reports(date_rep);
CREATE INDEX idx_reports_country_id ON reports(country_id);

