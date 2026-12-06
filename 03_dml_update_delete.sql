UPDATE employee
SET    salary = ROUND(salary * 1.05, 2)
WHERE  job_title = 'Technician';

UPDATE customer
SET    email = 'office@ortakoyresidences.com'
WHERE  customer_name = 'Ortakoy Residences';

UPDATE energy_sale
SET    payment_status = 'Overdue'
WHERE  payment_status = 'Pending'
  AND  sale_date < CURRENT_DATE - INTERVAL '30 days';

UPDATE power_plant
SET    capacity_mw     = capacity_mw + 2,
       commission_date = commission_date + INTERVAL '3 months'
WHERE  plant_name = 'Nicosia Industrial Zone Solar'
  AND  status = 'Planned';


INSERT INTO customer (customer_name, customer_type, location, email)
VALUES ('Temporary Test Customer', 'Residential', 'Kumsal', 'test@example.com');

DELETE FROM customer
WHERE  customer_name = 'Temporary Test Customer'
  AND  NOT EXISTS (SELECT 1 FROM energy_sale s WHERE s.customer_id = customer.customer_id);

INSERT INTO energy_production (plant_id, production_month, energy_mwh, peak_output_mw, downtime_hours)
VALUES (4, '2026-12-01', 99999, 0, 0);

DELETE FROM energy_production
WHERE  plant_id = 4
  AND  production_month = '2026-12-01';

SELECT * FROM energy_source_type;
SELECT * FROM power_plant;
SELECT * FROM employee;
SELECT * FROM energy_production;
SELECT * FROM customer;
SELECT * FROM energy_sale;
