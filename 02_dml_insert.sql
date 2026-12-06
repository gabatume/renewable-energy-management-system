-- =====================================================================
-- Renewable Energy Management System (REMS) - Nicosia
-- File 2/4 : DML - INSERT statements (populating the database)
-- Run after 01_ddl.sql
-- =====================================================================

-- ENERGY_SOURCE_TYPE
INSERT INTO energy_source_type (source_name, description, co2_saving_kg_mwh) VALUES
    ('Solar', 'Photovoltaic panels converting sunlight to electricity', 450.0),
    ('Wind', 'Wind turbines driven by wind flow', 480.0),
    ('Biomass', 'Burning agricultural residue and wood chips', 230.0),
    ('Biogas', 'Gas from animal and food waste burned in a gas engine', 250.0),
    ('Geothermal', 'Underground heat used to drive turbines (no plant yet)', 400.0);

-- POWER_PLANT
INSERT INTO power_plant (plant_name, source_type_id, location, capacity_mw, commission_date, status) VALUES
    ('Haspolat Solar Park', 1, 'Haspolat', 20.0, '2018-04-15', 'Active'),
    ('Alaykoy Solar Field', 1, 'Alaykoy', 15.0, '2020-05-05', 'Active'),
    ('Degirmenlik Wind Farm', 2, 'Degirmenlik', 12.0, '2019-06-20', 'Active'),
    ('Gonyeli Rooftop Solar', 1, 'Gonyeli', 3.0, '2023-07-01', 'Active'),
    ('Kanlikoy Biomass Plant', 3, 'Kanlikoy', 6.0, '2017-11-11', 'Active'),
    ('Hamitkoy Biogas Unit', 4, 'Hamitkoy', 2.0, '2021-01-20', 'Active'),
    ('Ortakoy Wind Park', 2, 'Ortakoy', 8.0, '2022-02-14', 'Under Maintenance'),
    ('Nicosia Industrial Zone Solar', 1, 'Industrial Zone', 10.0, '2027-06-01', 'Planned');

-- EMPLOYEE (managers first, so that manager_id references already exist)
INSERT INTO employee (first_name, last_name, email, phone, job_title, hire_date, salary, plant_id, manager_id) VALUES
    ('Ahmet', 'Yilmaz', 'ahmet.yilmaz@rems.com', '+90 533 111 2201', 'Plant Manager', '2015-02-01', 5200, 1, NULL),
    ('Elena', 'Georgiou', 'elena.georgiou@rems.com', '+90 533 111 2202', 'Plant Manager', '2016-08-15', 5400, 3, NULL),
    ('Ayse', 'Demir', 'ayse.demir@rems.com', '+90 533 111 2203', 'Plant Manager', '2011-12-01', 5800, 5, NULL),
    ('Can', 'Ozturk', 'can.ozturk@rems.com', '+90 533 222 3301', 'Engineer', '2018-06-01', 3900, 1, 1),
    ('Selin', 'Aydin', 'selin.aydin@rems.com', '+90 533 222 3302', 'Technician', '2019-09-15', 2600, 1, 1),
    ('David', 'Miller', 'david.miller@rems.com', '+90 533 222 3303', 'Engineer', '2020-06-01', 4000, 2, 1),
    ('Fatma', 'Koc', 'fatma.koc@rems.com', '+90 533 222 3304', 'Technician', '2022-05-05', 2400, 2, 1),
    ('Andreas', 'Christou', 'andreas.christou@rems.com', '+90 533 222 3305', 'Engineer', '2017-04-01', 4100, 3, 2),
    ('Burak', 'Sahin', 'burak.sahin@rems.com', '+90 533 222 3306', 'Technician', '2020-02-01', 2500, 7, 2),
    ('Sofia', 'Andreou', 'sofia.andreou@rems.com', '+90 533 222 3307', 'Technician', '2023-01-15', 2350, 7, 2),
    ('Hasan', 'Polat', 'hasan.polat@rems.com', '+90 533 222 3308', 'Operator', '2018-03-03', 2200, 5, 3),
    ('Omer', 'Gunes', 'omer.gunes@rems.com', NULL, 'Operator', '2021-02-10', 2250, 6, 3),
    ('Kerem', 'Yildiz', 'kerem.yildiz@rems.com', '+90 533 222 3310', 'Technician', '2023-08-01', 2450, 4, 1),
    ('Deniz', 'Erdem', 'deniz.erdem@rems.com', '+90 533 222 3311', 'Analyst', '2025-09-01', 3500, NULL, NULL);

-- ENERGY_PRODUCTION (monthly, June - November 2026)
INSERT INTO energy_production (plant_id, production_month, energy_mwh, peak_output_mw, downtime_hours) VALUES
    (1, '2026-06-01', 3609.04, 19.17, 13.7),
    (1, '2026-07-01', 4088.32, 17.96, 1.7),
    (1, '2026-08-01', 3904.17, 16.92, 4.5),
    (1, '2026-09-01', 3072.36, 17.01, 12.6),
    (1, '2026-10-01', 2479.83, 18.03, 5.1),
    (1, '2026-11-01', 1951.05, 18.81, 13.9),
    (2, '2026-06-01', 2880.71, 13.88, 15.1),
    (2, '2026-07-01', 2861.67, 12.6, 8.6),
    (2, '2026-08-01', 2957.12, 12.91, 2.1),
    (2, '2026-09-01', 2571.93, 13.94, 14.6),
    (2, '2026-10-01', 1984.47, 12.85, 15.6),
    (2, '2026-11-01', 1579.52, 12.35, 1.6),
    (3, '2026-06-01', 2613.45, 11.31, 12.4),
    (3, '2026-07-01', 3190.14, 10.89, 14.0),
    (3, '2026-08-01', 3153.79, 10.44, 13.2),
    (3, '2026-09-01', 2313.18, 10.92, 9.5),
    (3, '2026-10-01', 2039.83, 9.92, 0.4),
    (3, '2026-11-01', 2548.06, 10.86, 5.1),
    (4, '2026-06-01', 541.81, 2.73, 14.8),
    (4, '2026-07-01', 651.82, 2.74, 5.8),
    (4, '2026-08-01', 577.78, 2.54, 16.8),
    (4, '2026-09-01', 494.92, 2.9, 16.3),
    (4, '2026-10-01', 390.22, 2.5, 15.9),
    (4, '2026-11-01', 297.2, 2.46, 5.9),
    (5, '2026-06-01', 3004.35, 5.51, 13.5),
    (5, '2026-07-01', 3003.87, 5.76, 15.9),
    (5, '2026-08-01', 3049.24, 5.71, 17.8),
    (5, '2026-09-01', 3313.88, 5.63, 12.4),
    (5, '2026-10-01', 3307.31, 4.99, 9.3),
    (5, '2026-11-01', 3220.46, 5.04, 0.5),
    (6, '2026-06-01', 744.5, 1.9, 2.0),
    (6, '2026-07-01', 766.94, 1.86, 17.6),
    (6, '2026-08-01', 741.93, 1.68, 8.3),
    (6, '2026-09-01', 834.2, 1.65, 15.8),
    (6, '2026-10-01', 833.27, 1.87, 16.7),
    (6, '2026-11-01', 757.35, 1.64, 12.5),
    (7, '2026-06-01', 1668.21, 6.75, 14.7),
    (7, '2026-07-01', 1971.64, 7.64, 5.5),
    (7, '2026-08-01', 1875.36, 6.67, 17.2),
    (7, '2026-09-01', 1491.52, 7.64, 7.5),
    (7, '2026-10-01', 244.25, 7.67, 349.7),
    (7, '2026-11-01', 306.68, 7.3, 332.5);

-- CUSTOMER
INSERT INTO customer (customer_name, customer_type, location, email, contract_start) VALUES
    ('Nicosia Turkish Municipality', 'Government', 'City Centre', 'energy@lefkosa.gov.ct.tr', '2019-01-01'),
    ('Cyprus International University', 'Government', 'Haspolat', 'facilities@ciu.edu.tr', '2020-09-01'),
    ('Nicosia State Hospital', 'Government', 'City Centre', 'technical@nsh.gov.ct.tr', '2018-03-15'),
    ('Gonyeli Shopping Centre', 'Commercial', 'Gonyeli', 'ops@gonyelimall.com', '2021-05-01'),
    ('Lefkosa Steel Works Ltd', 'Industrial', 'Industrial Zone', 'plant@lefkosasteel.com', '2017-06-01'),
    ('Alaykoy Food Processing', 'Industrial', 'Alaykoy', 'info@alaykoyfood.com', '2019-11-20'),
    ('Dereboyu Hotel', 'Commercial', 'Dereboyu', 'admin@dereboyuhotel.com', '2022-02-01'),
    ('Green Homes Cooperative', 'Residential', 'Hamitkoy', 'contact@greenhomes.org', '2023-04-10'),
    ('Kumsal Housing Union', 'Residential', 'Kumsal', 'union@kumsalhousing.org', '2024-01-15'),
    ('Ortakoy Residences', 'Residential', 'Ortakoy', NULL, '2025-03-01'),
    ('Haspolat Eco Village', 'Residential', 'Haspolat', 'hello@haspolateco.org', '2026-11-20');

-- ENERGY_SALE
INSERT INTO energy_sale (customer_id, plant_id, sale_date, energy_mwh, price_per_mwh, payment_status) VALUES
    (6, 5, '2026-06-25', 1800.41, 99.75, 'Paid'),
    (9, 7, '2026-06-25', 110.89, 95.14, 'Paid'),
    (2, 3, '2026-06-27', 598.69, 98.58, 'Paid'),
    (1, 4, '2026-06-28', 300.19, 92.31, 'Paid'),
    (5, 6, '2026-06-28', 1304.52, 96.34, 'Paid'),
    (1, 6, '2026-07-26', 566.49, 99.12, 'Paid'),
    (5, 1, '2026-07-27', 2013.18, 86.22, 'Paid'),
    (9, 7, '2026-07-27', 110.54, 97.65, 'Paid'),
    (2, 5, '2026-07-28', 323.73, 92.41, 'Paid'),
    (6, 1, '2026-07-28', 2270.57, 88.03, 'Paid'),
    (8, 3, '2026-07-28', 114.17, 99.93, 'Paid'),
    (2, 4, '2026-08-25', 614.11, 94.99, 'Paid'),
    (3, 6, '2026-08-25', 479.25, 102.37, 'Paid'),
    (7, 3, '2026-08-26', 540.0, 131.58, 'Paid'),
    (4, 5, '2026-08-27', 441.25, 139.75, 'Paid'),
    (1, 7, '2026-08-28', 640.4, 92.66, 'Paid'),
    (5, 7, '2026-08-28', 728.86, 90.81, 'Paid'),
    (5, 1, '2026-09-25', 1329.44, 92.57, 'Paid'),
    (1, 4, '2026-09-26', 683.96, 92.94, 'Paid'),
    (8, 2, '2026-09-26', 171.88, 96.34, 'Paid'),
    (10, 6, '2026-09-26', 109.41, 101.0, 'Paid'),
    (2, 6, '2026-09-27', 692.63, 104.52, 'Paid'),
    (6, 3, '2026-09-27', 1120.18, 92.62, 'Paid'),
    (9, 2, '2026-09-27', 153.52, 104.78, 'Paid'),
    (3, 2, '2026-09-28', 941.34, 98.33, 'Paid'),
    (2, 3, '2026-10-25', 525.54, 91.81, 'Overdue'),
    (6, 3, '2026-10-25', 1454.0, 96.53, 'Overdue'),
    (9, 2, '2026-10-25', 140.77, 98.94, 'Pending'),
    (10, 5, '2026-10-25', 139.53, 95.9, 'Pending'),
    (5, 4, '2026-10-27', 2446.28, 95.68, 'Paid'),
    (7, 2, '2026-10-27', 360.12, 121.05, 'Overdue'),
    (1, 6, '2026-10-28', 436.1, 102.16, 'Overdue'),
    (1, 1, '2026-11-25', 539.03, 101.54, 'Pending'),
    (3, 6, '2026-11-25', 660.12, 103.55, 'Pending'),
    (5, 7, '2026-11-25', 1183.05, 93.98, 'Pending'),
    (9, 7, '2026-11-25', 51.97, 98.23, 'Paid'),
    (7, 1, '2026-11-26', 616.68, 122.91, 'Pending'),
    (6, 6, '2026-11-27', 1073.02, 89.04, 'Paid'),
    (2, 7, '2026-11-28', 587.63, 90.53, 'Pending'),
    (4, 3, '2026-11-28', 483.02, 129.67, 'Pending');
