-- =====================================================================
-- Renewable Energy Management System (REMS) - Nicosia
-- File 3/4 : DML - UPDATE and DELETE statements
-- Run after 02_dml_insert.sql
-- =====================================================================

-- ---------- UPDATE ----------

-- U1. Give all technicians a 5% salary raise
UPDATE employee
SET    salary = ROUND(salary * 1.05, 2)
WHERE  job_title = 'Technician';

-- U2. A customer that had no e-mail address now gives one
UPDATE customer
SET    email = 'office@ortakoyresidences.com'
WHERE  customer_name = 'Ortakoy Residences';

-- U3. Mark pending sales older than 30 days as overdue
UPDATE energy_sale
SET    payment_status = 'Overdue'
WHERE  payment_status = 'Pending'
  AND  sale_date < CURRENT_DATE - INTERVAL '30 days';

-- U4. The planned Industrial Zone solar plant is enlarged by 2 MW and delayed 3 months
UPDATE power_plant
SET    capacity_mw     = capacity_mw + 2,
       commission_date = commission_date + INTERVAL '3 months'
WHERE  plant_name = 'Nicosia Industrial Zone Solar'
  AND  status = 'Planned';

-- ---------- DELETE ----------

-- D1. Insert a temporary customer and delete it (only if it has no sales)
INSERT INTO customer (customer_name, customer_type, location, email)
VALUES ('Temporary Test Customer', 'Residential', 'Kumsal', 'test@example.com');

DELETE FROM customer
WHERE  customer_name = 'Temporary Test Customer'
  AND  NOT EXISTS (SELECT 1 FROM energy_sale s WHERE s.customer_id = customer.customer_id);

-- D2. Insert a wrong production record by mistake, then delete it
INSERT INTO energy_production (plant_id, production_month, energy_mwh, peak_output_mw, downtime_hours)
VALUES (4, '2026-12-01', 99999, 0, 0);

DELETE FROM energy_production
WHERE  plant_id = 4
  AND  production_month = '2026-12-01';

-- D3. Constraint demonstration (this statement FAILS on purpose):
--     a plant that has sales cannot be deleted (ON DELETE RESTRICT)
-- DELETE FROM power_plant WHERE plant_name = 'Haspolat Solar Park';
--   ERROR: update or delete on table "power_plant" violates foreign key constraint
--          "energy_sale_plant_id_fkey" on table "energy_sale"

-- ---------- Show the content of every table ----------
SELECT * FROM energy_source_type;
SELECT * FROM power_plant;
SELECT * FROM employee;
SELECT * FROM energy_production;
SELECT * FROM customer;
SELECT * FROM energy_sale;
