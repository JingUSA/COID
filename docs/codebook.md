# COID Data Dictionary

**Cyber Operations Incident Database**  
Source: CFR Cyber Operations Tracker (August 2005 – March 2023)  
Author: Jing Tao | EPPS 6354 | April 2026

---

## Overview

| Metric | Value |
|---|---|
| Raw source rows | 2,142 |
| Unique incidents | 792 |
| Targeting records | 2,118 |
| Sponsor states | 58 |
| Victim countries | 119 |
| Tables | 5 |

---

## Table: `country`

Shared dimension for all geographic references. One row per sovereign state.  
Countries appear in two roles: sponsor (via `incident.sponsor_country`) and victim (via `incident_target.country_alpha3`).

| Column | Type | Constraints | Description |
|---|---|---|---|
| `country_alpha3` | CHAR(3) | PRIMARY KEY | ISO 3166-1 alpha-3 code (e.g. `USA`, `CHN`, `RUS`) |
| `country_name` | VARCHAR(100) | NOT NULL | Full country name |

**Row count:** 119

---

## Table: `type`

Dimension table for operation type. Controlled vocabulary — 7 valid values.

| Column | Type | Constraints | Description |
|---|---|---|---|
| `type_id` | INTEGER | PRIMARY KEY | Auto-generated surrogate key |
| `type_name` | VARCHAR(50) | NOT NULL, UNIQUE | Operation type label |

**Valid values:**

| type_id | type_name |
|---|---|
| 1 | Espionage |
| 2 | Financial Theft |
| 3 | Sabotage |
| 4 | Denial of service |
| 5 | Data destruction |
| 6 | Defacement |
| 7 | Doxing |

---

## Table: `category`

Dimension table for target sector. Controlled vocabulary — 4 valid values.

| Column | Type | Constraints | Description |
|---|---|---|---|
| `category_id` | INTEGER | PRIMARY KEY | Auto-generated surrogate key |
| `category_name` | VARCHAR(50) | NOT NULL, UNIQUE | Target sector label |

**Valid values:**

| category_id | category_name |
|---|---|
| 1 | Government |
| 2 | Private sector |
| 3 | Military |
| 4 | Civil society |

---

## Table: `incident`

One row per unique cyber operation. Central fact table.

| Column | Type | Constraints | Description |
|---|---|---|---|
| `incident_id` | INTEGER | PRIMARY KEY | Auto-generated surrogate key |
| `title` | VARCHAR(300) | NOT NULL | Operation name as recorded by CFR |
| `incident_date` | DATE | nullable | Date of public disclosure; NULL for ~16 records with unparseable dates |
| `description` | TEXT | | Narrative description of the operation |
| `affiliations` | TEXT | | Associated threat actor groups or APT names |
| `response` | TEXT | | Victim government or organization response |
| `sources` | TEXT | | Source URLs concatenated with pipe (`\|`) separator |
| `sponsor_country` | CHAR(3) | FK → country | ISO alpha-3 of sponsoring state; NULL for 28 multi-sponsor records |

**Row count:** 792  
**Date range:** August 2005 – March 2023  
**Known issue:** 28 records carry multi-state sponsor values (e.g. "United Kingdom, United States") and are coded as NULL in `sponsor_country`.

---

## Table: `incident_target`

One row per targeting record. Bridge table resolving the many-to-many relationship between `incident` and `country`.

| Column | Type | Constraints | Description |
|---|---|---|---|
| `target_id` | INTEGER | PRIMARY KEY | Surrogate key |
| `incident_id` | INTEGER | NOT NULL, FK → incident | Parent operation |
| `country_alpha3` | CHAR(3) | NOT NULL, FK → country | Victim country (ISO alpha-3) |
| `type_id` | INTEGER | FK → type, nullable | Operation type; NULL for 108 records |
| `category_id` | INTEGER | FK → category, nullable | Target sector; NULL for 27 records |
| `victims` | TEXT | | Names of specific organizations targeted |

**Row count:** 2,118  
**Note:** 24 raw rows excluded due to NULL `COUNTRY_ALPHA` in source data (1.1% of raw data).

---

## Key Summary Statistics

| Metric | Value |
|---|---|
| Most targeted country | United States (328 records) |
| Most active sponsor | China (270 unique incidents) |
| Dominant operation type | Espionage (88.3% of typed records) |
| Most targeted sector | Government (37.3%) and Private sector (37.0%) |
| Most active bilateral pair | China → United States (133 incidents) |
| Peak year | 2022 (147 unique incidents) |
| Annualized rate pre-2020 | ~86 incidents/year |
| Annualized rate post-2020 | ~243 incidents/year |

---

## Joining with External Datasets

`country_alpha3` uses the ISO 3166-1 alpha-3 standard and can be joined directly with:

- **V-Dem** (country_text_id or iso3)
- **World Values Survey** (B_COUNTRY_ALPHA)
- **Correlates of War** (ccode requires a crosswalk)
- **GDELT** (ActionGeo_CountryCode requires alpha-2 → alpha-3 conversion)
