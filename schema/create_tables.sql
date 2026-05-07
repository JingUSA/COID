-- ============================================================
-- Cyber Operations Incident Database (COID)
-- Schema: create_tables.sql
-- PostgreSQL 18
-- Author: Jing Tao | EPPS 6354 | April 2026
-- Source: CFR Cyber Operations Tracker (2005-2023)
-- ============================================================

-- Run order: country → type → category → incident → incident_target

CREATE TABLE country (
    country_alpha3  CHAR(3)         PRIMARY KEY,
    country_name    VARCHAR(100)    NOT NULL
);

CREATE TABLE type (
    type_id     SERIAL          PRIMARY KEY,
    type_name   VARCHAR(50)     NOT NULL UNIQUE
);

-- Valid values: Espionage, Financial Theft, Sabotage,
--               Denial of service, Data destruction, Defacement, Doxing

CREATE TABLE category (
    category_id     SERIAL          PRIMARY KEY,
    category_name   VARCHAR(50)     NOT NULL UNIQUE
);

-- Valid values: Government, Private sector, Military, Civil society

CREATE TABLE incident (
    incident_id     SERIAL          PRIMARY KEY,
    title           VARCHAR(300)    NOT NULL,
    incident_date   DATE,                           -- NULL for ~16 unparseable dates
    description     TEXT,
    affiliations    TEXT,
    response        TEXT,
    sources         TEXT,                           -- pipe-separated source URLs
    sponsor_country CHAR(3)
        REFERENCES country(country_alpha3)
        ON DELETE SET NULL                          -- NULL for 28 multi-sponsor records
);

CREATE TABLE incident_target (
    target_id       SERIAL      PRIMARY KEY,
    incident_id     INTEGER     NOT NULL
        REFERENCES incident(incident_id)
        ON DELETE CASCADE,
    country_alpha3  CHAR(3)     NOT NULL
        REFERENCES country(country_alpha3),
    type_id         INTEGER
        REFERENCES type(type_id),                  -- NULL ok: 108 records
    category_id     INTEGER
        REFERENCES category(category_id),          -- NULL ok: 27 records
    victims         TEXT
);

-- Indexes for frequent query patterns
CREATE INDEX idx_incident_date    ON incident        (incident_date);
CREATE INDEX idx_incident_sponsor ON incident        (sponsor_country);
CREATE INDEX idx_target_incident  ON incident_target (incident_id);
CREATE INDEX idx_target_country   ON incident_target (country_alpha3);

-- Seed dimension tables
INSERT INTO type (type_name) VALUES
    ('Espionage'),
    ('Financial Theft'),
    ('Sabotage'),
    ('Denial of service'),
    ('Data destruction'),
    ('Defacement'),
    ('Doxing');

INSERT INTO category (category_name) VALUES
    ('Government'),
    ('Private sector'),
    ('Military'),
    ('Civil society');
