# Data Management – Storm Analysis & COVID-19 SQL

Two data management courseworks from **COMP1204 – Data Management** at the University of Southampton, covering shell scripting for data extraction and SQL database design with normalisation.

## CW1: Storm Data Extraction

A Bash script that parses KML (Keyhole Markup Language) files containing hurricane/storm tracking data and extracts structured information into CSV format.

### What it does
- Parses timestamps, coordinates, pressure readings, and wind intensities from KML files
- Outputs a clean CSV with columns: Timestamp, Latitude, Longitude, MinSeaLevelPressure, MaxIntensity
- Handles missing data gracefully

### Tech
- Bash scripting
- grep/regex for data extraction
- KML file parsing

### Usage
```bash
./create_csv.sh input.kml output.csv
```

---

## CW2: COVID-19 Deaths Database

SQL exercises for designing, normalising, and querying a database of COVID-19 death statistics across European countries.

### Exercises
| File | Description |
|---|---|
| `ex11.sql` | Database schema design — normalised `countries` and `reports` tables with foreign keys and indexing |
| `ex12.sql` | Data decomposition — splitting flat dataset into `daily_deaths` and `country_info` tables |
| `ex14.sql` | Aggregate query — worldwide total cases and deaths |
| `ex15.sql` | Filtered query — UK cases ordered by date |
| `ex16–ex19.sql` | Advanced queries — joins, grouping, date filtering, and cross-country comparisons |

### Tech
- SQLite
- Database normalisation (1NF → 3NF)
- Indexing and query optimisation
- Foreign key constraints

## Project Structure

```
├── cw1-storm-data/
│   ├── create_csv.sh          # KML → CSV extraction script
│   └── git.log                # Git history log
├── cw2-covid-sql/
│   ├── dataset.sql            # Original flat dataset
│   ├── dataset2.sql           # Alternative dataset
│   ├── dataset3.sql           # Alternative dataset
│   ├── ex11.sql               # Schema design (normalised)
│   ├── ex12.sql               # Data decomposition
│   ├── ex14.sql               # Worldwide totals query
│   ├── ex15.sql               # UK cases query
│   ├── ex16.sql – ex19.sql    # Advanced queries
└── README.md
```

## Coursework Context

Built for **COMP1204 – Data Management** at the University of Southampton. The coursework covers practical skills in shell scripting, data extraction, relational database design, SQL querying, and normalisation theory.
