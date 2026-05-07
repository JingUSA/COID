# COID: Cyber Operations Incident Database

A normalized relational database of state-sponsored cyber operations built from the
[CFR Cyber Operations Tracker](https://www.cfr.org/cyber-operations/).

| | |
|---|---|
| **Coverage** | August 2005 – March 2023 |
| **Unique incidents** | 792 |
| **Targeting records** | 2,118 |
| **Sponsor states** | 58 |
| **Victim countries** | 119 |
| **Database** | PostgreSQL 18 |

---

## Schema

Five normalized tables: `country`, `incident`, `type`, `category`, `incident_target`

See **[docs/codebook.md](docs/codebook.md)** for full variable descriptions, controlled vocabularies, and join keys.

```
country ──┬── incident ── incident_target ──┬── type
          │                    │             └── category
          └────────────────────┘ (victim role)
```

---

## Quick Start

### Option A — CSV (R / Python / Stata, no setup required)

Download the `/data` folder, then:

**R**
```r
library(readr)
incident        <- read_csv("data/incident.csv")
incident_target <- read_csv("data/incident_target.csv")
country         <- read_csv("data/country.csv")
type_tbl        <- read_csv("data/type.csv")
category_tbl    <- read_csv("data/category.csv")
```

Or read directly from GitHub (no download needed):
```r
base <- "https://raw.githubusercontent.com/[username]/COID/main/data/"
incident <- read_csv(paste0(base, "incident.csv"))
```

**Python**
```python
import pandas as pd

base = "https://raw.githubusercontent.com/[username]/COID/main/data/"
incident        = pd.read_csv(base + "incident.csv", parse_dates=["incident_date"])
incident_target = pd.read_csv(base + "incident_target.csv")
country         = pd.read_csv(base + "country.csv")
```

**Stata**
```stata
import delimited "data/incident.csv", clear
```

---

### Option B — SQLite (zero configuration)

Download `data/coid.db` and open with [DB Browser for SQLite](https://sqlitebrowser.org/), or query in Python:

```python
import sqlite3, pandas as pd
conn = sqlite3.connect("data/coid.db")

df = pd.read_sql("""
    SELECT c.country_name, COUNT(*) AS incidents
    FROM incident i
    JOIN country c ON i.sponsor_country = c.country_alpha3
    GROUP BY c.country_name
    ORDER BY incidents DESC
    LIMIT 5
""", conn)
print(df)
```

---

### Option C — PostgreSQL (full relational database)

```bash
# Clone the repository
git clone https://github.com/[username]/COID.git
cd COID

# Restore the database
createdb coid
psql coid < schema/coid_dump.sql

# Verify
psql coid -c "SELECT COUNT(*) FROM incident;"
# Expected: 792

# Run the query library
psql coid -f queries/library.sql
```

---

## Example Queries

**Most active sponsors:**
```sql
SELECT c.country_name, COUNT(*) AS incidents
FROM incident i
JOIN country c ON i.sponsor_country = c.country_alpha3
GROUP BY c.country_name
ORDER BY incidents DESC LIMIT 5;
```

**Top attacker–victim pairs:**
```sql
SELECT c_sp.country_name AS sponsor,
       c_vt.country_name AS victim,
       COUNT(*)           AS incidents
FROM incident i
JOIN country c_sp ON i.sponsor_country = c_sp.country_alpha3
JOIN incident_target it ON i.incident_id = it.incident_id
JOIN country c_vt ON it.country_alpha3 = c_vt.country_alpha3
GROUP BY sponsor, victim
ORDER BY incidents DESC LIMIT 10;
```

See **[queries/library.sql](queries/library.sql)** for all 10 ready-to-run queries.

---

## Repository Structure

```
COID/
├── README.md
├── data/
│   ├── country.csv
│   ├── type.csv
│   ├── category.csv
│   ├── incident.csv
│   ├── incident_target.csv
│   └── coid.db              ← SQLite version
├── schema/
│   ├── create_tables.sql    ← DDL only (no data)
│   └── coid_dump.sql        ← Full PostgreSQL dump
├── etl/
│   └── export_sqlite.py     ← Converts CSVs → coid.db
├── queries/
│   └── library.sql          ← 10 representative queries
└── docs/
    └── codebook.md          ← Data dictionary
```

---

## Known Limitations

- **Multi-sponsor records:** 28 incidents with joint attributions (e.g. "United Kingdom, United States") have `sponsor_country = NULL`
- **Missing victim country:** 24 raw rows excluded from `incident_target` due to missing country codes (1.1% of raw data)
- **Source language bias:** CFR Tracker relies on English-language open-source reporting; non-Western incidents are likely undercounted
- **Attribution uncertainty:** Sponsor attribution reflects public reporting, not confirmed intelligence

---

## Joining with External Datasets

`country_alpha3` uses the ISO 3166-1 alpha-3 standard and joins directly with V-Dem, World Values Survey, and most IR datasets.

---

## Citation

```
Tao, Jing. 2026. "Cyber Operations Incident Database (COID)."
GitHub. https://github.com/[username]/COID

Data source: Council on Foreign Relations Cyber Operations Tracker.
https://www.cfr.org/cyber-operations/
```

---

## Author

Jing Tao | PhD Candidate, Political Science | University of Texas at Dallas  
EPPS 6354 Information Management | Spring 2026
