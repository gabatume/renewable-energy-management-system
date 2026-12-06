# Renewable Energy Management System (REMS) – Nicosia
CMPE343 – Database Management Systems and Programming I – Term Project (Fall 2026-2027)

A PostgreSQL database (hosted on Supabase) that manages the renewable power plants in the Nicosia district: their energy sources, staff, monthly production, customers and energy sales.

## Files
| File | Content |
|---|---|
| `er_diagram.png` / `er_diagram.mmd` | ER diagram (6 entities) |
| `01_ddl.sql` | CREATE TABLE statements with PK, FK, UNIQUE, CHECK, NOT NULL, DEFAULT constraints |
| `02_dml_insert.sql` | INSERT statements (sample data, June–November 2026) |
| `03_dml_update_delete.sql` | UPDATE / DELETE examples and SELECT * of all tables |
| `04_queries.sql` | 18 management queries (joins, subqueries, GROUP BY, window, string and date functions) |

## How to run
Run the files in order (01 → 04) in the Supabase SQL Editor.

## Tables
energy_source_type, power_plant, employee, energy_production, customer, energy_sale

## Assumptions
- The system covers only plants and customers located in the Nicosia district; `location` stores the village or area (e.g. Haspolat, Gonyeli).
- Every plant uses exactly one energy source type.
- Production is stored as monthly totals (one row per plant per month).
- An employee works at most at one plant; head-office staff have no plant. Managers are also employees (self-referencing FK).
- A sale records energy sold by one plant to one customer at an agreed price per MWh.
- Prices are in EUR, energy in MWh, capacity in MW.
