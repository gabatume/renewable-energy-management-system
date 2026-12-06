-- =====================================================================
-- Renewable Energy Management System (REMS) - Nicosia
-- CMPE343 Term Project - Fall 2026-2027
-- File 1/4 : DDL (Data Definition Language)
-- DBMS     : PostgreSQL (Supabase)
-- Scope    : renewable power plants located in the Nicosia district
-- =====================================================================

-- Drop tables in reverse dependency order so the script can be re-run
DROP TABLE IF EXISTS energy_sale        CASCADE;
DROP TABLE IF EXISTS energy_production  CASCADE;
DROP TABLE IF EXISTS employee           CASCADE;
DROP TABLE IF EXISTS customer           CASCADE;
DROP TABLE IF EXISTS power_plant        CASCADE;
DROP TABLE IF EXISTS energy_source_type CASCADE;

-- ---------------------------------------------------------------------
-- 1. ENERGY_SOURCE_TYPE : Solar, Wind, Biomass, Biogas ...
-- ---------------------------------------------------------------------
CREATE TABLE energy_source_type (
    source_type_id     SERIAL        PRIMARY KEY,
    source_name        VARCHAR(30)   NOT NULL UNIQUE,
    description        VARCHAR(200),
    co2_saving_kg_mwh  NUMERIC(7,2)  NOT NULL CHECK (co2_saving_kg_mwh >= 0)  -- CO2 avoided per MWh
);

-- ---------------------------------------------------------------------
-- 2. POWER_PLANT : renewable power plants in Nicosia
-- ---------------------------------------------------------------------
CREATE TABLE power_plant (
    plant_id         SERIAL        PRIMARY KEY,
    plant_name       VARCHAR(80)   NOT NULL UNIQUE,
    source_type_id   INT           NOT NULL
                     REFERENCES energy_source_type(source_type_id)
                     ON UPDATE CASCADE ON DELETE RESTRICT,
    location         VARCHAR(40)   NOT NULL,            -- village / area inside Nicosia
    capacity_mw      NUMERIC(6,2)  NOT NULL CHECK (capacity_mw > 0),
    commission_date  DATE          NOT NULL,
    status           VARCHAR(20)   NOT NULL DEFAULT 'Active'
                     CHECK (status IN ('Active','Under Maintenance','Decommissioned','Planned'))
);

-- ---------------------------------------------------------------------
-- 3. EMPLOYEE : staff working at the plants
--    manager_id is a self-referencing (recursive) foreign key
-- ---------------------------------------------------------------------
CREATE TABLE employee (
    employee_id  SERIAL         PRIMARY KEY,
    first_name   VARCHAR(40)    NOT NULL,
    last_name    VARCHAR(40)    NOT NULL,
    email        VARCHAR(100)   NOT NULL UNIQUE
                 CHECK (email LIKE '%_@_%._%'),
    phone        VARCHAR(20),
    job_title    VARCHAR(30)    NOT NULL
                 CHECK (job_title IN ('Plant Manager','Engineer','Technician','Operator','Analyst')),
    hire_date    DATE           NOT NULL DEFAULT CURRENT_DATE,
    salary       NUMERIC(10,2)  NOT NULL CHECK (salary > 0),
    plant_id     INT            REFERENCES power_plant(plant_id)
                 ON UPDATE CASCADE ON DELETE SET NULL,
    manager_id   INT            REFERENCES employee(employee_id)
                 ON DELETE SET NULL
);

-- ---------------------------------------------------------------------
-- 4. ENERGY_PRODUCTION : monthly energy produced by each plant
-- ---------------------------------------------------------------------
CREATE TABLE energy_production (
    production_id    SERIAL        PRIMARY KEY,
    plant_id         INT           NOT NULL
                     REFERENCES power_plant(plant_id)
                     ON UPDATE CASCADE ON DELETE CASCADE,
    production_month DATE          NOT NULL,              -- first day of the month
    energy_mwh       NUMERIC(10,2) NOT NULL CHECK (energy_mwh >= 0),
    peak_output_mw   NUMERIC(6,2)  NOT NULL CHECK (peak_output_mw >= 0),
    downtime_hours   NUMERIC(6,2)  NOT NULL DEFAULT 0 CHECK (downtime_hours BETWEEN 0 AND 744),
    CONSTRAINT uq_plant_month UNIQUE (plant_id, production_month)
);

-- ---------------------------------------------------------------------
-- 5. CUSTOMER : buyers of the energy, located in Nicosia
-- ---------------------------------------------------------------------
CREATE TABLE customer (
    customer_id     SERIAL        PRIMARY KEY,
    customer_name   VARCHAR(80)   NOT NULL,
    customer_type   VARCHAR(20)   NOT NULL
                    CHECK (customer_type IN ('Residential','Commercial','Industrial','Government')),
    location        VARCHAR(40)   NOT NULL,
    email           VARCHAR(100)  UNIQUE,
    contract_start  DATE          NOT NULL DEFAULT CURRENT_DATE
);

-- ---------------------------------------------------------------------
-- 6. ENERGY_SALE : energy sold from a plant to a customer
-- ---------------------------------------------------------------------
CREATE TABLE energy_sale (
    sale_id        SERIAL        PRIMARY KEY,
    customer_id    INT           NOT NULL
                   REFERENCES customer(customer_id)
                   ON UPDATE CASCADE ON DELETE RESTRICT,
    plant_id       INT           NOT NULL
                   REFERENCES power_plant(plant_id)
                   ON UPDATE CASCADE ON DELETE RESTRICT,
    sale_date      DATE          NOT NULL,
    energy_mwh     NUMERIC(10,2) NOT NULL CHECK (energy_mwh > 0),
    price_per_mwh  NUMERIC(8,2)  NOT NULL CHECK (price_per_mwh > 0),
    payment_status VARCHAR(10)   NOT NULL DEFAULT 'Pending'
                   CHECK (payment_status IN ('Paid','Pending','Overdue'))
);
