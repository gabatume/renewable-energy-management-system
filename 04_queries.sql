-- =====================================================================
-- Renewable Energy Management System (REMS) - Nicosia
-- File 4/4 : SQL QUERIES for management reporting
-- Run after 03_dml_update_delete.sql
-- =====================================================================

-- Q1. All power plants with their energy source, largest capacity first (JOIN, ORDER BY)
SELECT p.plant_name,
       s.source_name,
       p.location,
       p.capacity_mw,
       p.status
FROM   power_plant p
JOIN   energy_source_type s ON s.source_type_id = p.source_type_id
ORDER  BY p.capacity_mw DESC;


-- Q2. Total energy produced by each plant (June-November 2026) and its capacity factor
--     capacity factor = produced energy / (capacity x hours in the period)
SELECT p.plant_name,
       SUM(e.energy_mwh) AS total_mwh,
       ROUND(SUM(e.energy_mwh) /
             (p.capacity_mw * 24 * (DATE '2026-12-01' - DATE '2026-06-01')) * 100, 1)
                         AS capacity_factor_pct
FROM   power_plant p
JOIN   energy_production e ON e.plant_id = p.plant_id
GROUP  BY p.plant_id, p.plant_name, p.capacity_mw
ORDER  BY total_mwh DESC;


-- Q3. Production statistics by energy source (GROUP BY with COUNT, SUM, AVG, MAX)
SELECT s.source_name,
       COUNT(DISTINCT p.plant_id)  AS number_of_plants,
       SUM(e.energy_mwh)           AS total_mwh,
       ROUND(AVG(e.energy_mwh), 2) AS avg_monthly_mwh,
       MAX(e.peak_output_mw)       AS highest_peak_mw
FROM   energy_source_type s
JOIN   power_plant p       ON p.source_type_id = s.source_type_id
JOIN   energy_production e ON e.plant_id       = p.plant_id
GROUP  BY s.source_name
ORDER  BY total_mwh DESC;


-- Q4. Monthly total production in Nicosia (date functions TO_CHAR, EXTRACT)
SELECT EXTRACT(MONTH FROM production_month)     AS month_no,
       TO_CHAR(production_month, 'FMMonth YYYY') AS month_name,
       SUM(energy_mwh)                           AS total_mwh,
       SUM(downtime_hours)                       AS total_downtime_h
FROM   energy_production
GROUP  BY production_month
ORDER  BY production_month;


-- Q5. Revenue per customer, only customers with more than 100,000 revenue
--     (string functions UPPER / CONCAT, HAVING)
SELECT UPPER(c.customer_name)                        AS customer,
       CONCAT(c.customer_type, ' - ', c.location)    AS type_and_location,
       COUNT(s.sale_id)                              AS number_of_sales,
       SUM(s.energy_mwh)                             AS total_mwh,
       ROUND(SUM(s.energy_mwh * s.price_per_mwh), 2) AS total_revenue
FROM   customer c
JOIN   energy_sale s ON s.customer_id = c.customer_id
GROUP  BY c.customer_id, c.customer_name, c.customer_type, c.location
HAVING SUM(s.energy_mwh * s.price_per_mwh) > 100000
ORDER  BY total_revenue DESC;


-- Q6. Customers who have not bought any energy yet (LEFT JOIN + IS NULL)
SELECT c.customer_name,
       c.customer_type,
       c.contract_start
FROM   customer c
LEFT   JOIN energy_sale s ON s.customer_id = c.customer_id
WHERE  s.sale_id IS NULL;


-- Q7. Energy source types that have no power plant yet (NOT EXISTS)
SELECT s.source_name,
       s.description
FROM   energy_source_type s
WHERE  NOT EXISTS (SELECT 1 FROM power_plant p WHERE p.source_type_id = s.source_type_id);


-- Q8. Plants whose total production is above the average plant production (nested subquery)
SELECT p.plant_name,
       SUM(e.energy_mwh) AS total_mwh
FROM   power_plant p
JOIN   energy_production e ON e.plant_id = p.plant_id
GROUP  BY p.plant_name
HAVING SUM(e.energy_mwh) > (SELECT AVG(plant_total)
                            FROM  (SELECT SUM(energy_mwh) AS plant_total
                                   FROM   energy_production
                                   GROUP  BY plant_id) t)
ORDER  BY total_mwh DESC;


-- Q9. Employees with their manager, workplace and years of service
--     (SELF JOIN, ||, COALESCE, AGE, DATE_PART)
SELECT e.first_name || ' ' || e.last_name                AS employee,
       e.job_title,
       COALESCE(m.first_name || ' ' || m.last_name, '-') AS manager,
       COALESCE(p.plant_name, 'Head Office')             AS workplace,
       DATE_PART('year', AGE(CURRENT_DATE, e.hire_date)) AS years_of_service
FROM   employee e
LEFT   JOIN employee m    ON m.employee_id = e.manager_id
LEFT   JOIN power_plant p ON p.plant_id    = e.plant_id
ORDER  BY years_of_service DESC;


-- Q10. Employees who earn more than the average salary of their job title (correlated subquery)
SELECT e.first_name || ' ' || e.last_name AS employee,
       e.job_title,
       e.salary,
       (SELECT ROUND(AVG(x.salary), 2)
        FROM   employee x
        WHERE  x.job_title = e.job_title)  AS avg_salary_of_title
FROM   employee e
WHERE  e.salary > (SELECT AVG(x.salary)
                   FROM   employee x
                   WHERE  x.job_title = e.job_title)
ORDER  BY e.job_title, e.salary DESC;


-- Q11. Number of employees and monthly salary cost per plant (LEFT JOIN, COUNT, SUM)
SELECT p.plant_name,
       COUNT(e.employee_id)        AS employees,
       COALESCE(SUM(e.salary), 0)  AS monthly_salary_cost
FROM   power_plant p
LEFT   JOIN employee e ON e.plant_id = p.plant_id
GROUP  BY p.plant_name
ORDER  BY monthly_salary_cost DESC;


-- Q12. Unpaid sales (Pending / Overdue) and days waited since the sale (date arithmetic)
SELECT c.customer_name,
       s.sale_date,
       s.payment_status,
       CURRENT_DATE - s.sale_date               AS days_waiting,
       ROUND(s.energy_mwh * s.price_per_mwh, 2) AS amount_due
FROM   energy_sale s
JOIN   customer c ON c.customer_id = s.customer_id
WHERE  s.payment_status IN ('Pending', 'Overdue')
ORDER  BY days_waiting DESC;


-- Q13. CO2 emissions avoided by each plant in tonnes (JOIN of 3 tables, arithmetic)
SELECT p.plant_name,
       s.source_name,
       SUM(e.energy_mwh)                                        AS total_mwh,
       ROUND(SUM(e.energy_mwh * s.co2_saving_kg_mwh) / 1000, 1) AS co2_saved_tonnes
FROM   power_plant p
JOIN   energy_source_type s ON s.source_type_id = p.source_type_id
JOIN   energy_production e  ON e.plant_id       = p.plant_id
GROUP  BY p.plant_name, s.source_name
ORDER  BY co2_saved_tonnes DESC;


-- Q14. Best production month of every plant (window function RANK)
SELECT plant_name, best_month, energy_mwh
FROM  (SELECT p.plant_name,
              TO_CHAR(e.production_month, 'FMMonth') AS best_month,
              e.energy_mwh,
              RANK() OVER (PARTITION BY e.plant_id ORDER BY e.energy_mwh DESC) AS rnk
       FROM   energy_production e
       JOIN   power_plant p ON p.plant_id = e.plant_id) t
WHERE  rnk = 1
ORDER  BY energy_mwh DESC;


-- Q15. Monthly sales revenue, running total and change from the previous month
--      (window functions SUM OVER and LAG, DATE_TRUNC)
SELECT TO_CHAR(month, 'YYYY-MM')                    AS month,
       revenue,
       SUM(revenue) OVER (ORDER BY month)           AS running_total,
       revenue - LAG(revenue) OVER (ORDER BY month) AS change_from_prev_month
FROM  (SELECT DATE_TRUNC('month', sale_date)            AS month,
              ROUND(SUM(energy_mwh * price_per_mwh), 2) AS revenue
       FROM   energy_sale
       GROUP  BY DATE_TRUNC('month', sale_date)) m
ORDER  BY month;


-- Q16. Customer e-mail domains (string functions SPLIT_PART, LOWER, LENGTH)
SELECT customer_name,
       LOWER(SPLIT_PART(email, '@', 2))  AS email_domain,
       LENGTH(SPLIT_PART(email, '@', 1)) AS username_length
FROM   customer
WHERE  email IS NOT NULL
ORDER  BY email_domain;


-- Q17. Average price per MWh by customer type compared with the overall average
SELECT c.customer_type,
       ROUND(AVG(s.price_per_mwh), 2) AS avg_price,
       ROUND(AVG(s.price_per_mwh) - (SELECT AVG(price_per_mwh) FROM energy_sale), 2)
                                      AS diff_from_overall
FROM   energy_sale s
JOIN   customer c ON c.customer_id = s.customer_id
GROUP  BY c.customer_type
ORDER  BY avg_price DESC;


-- Q18. Plants with more than 100 hours of downtime in any month (EXISTS, CASE)
SELECT p.plant_name,
       p.status,
       (SELECT MAX(downtime_hours) FROM energy_production ep
        WHERE  ep.plant_id = p.plant_id)          AS worst_month_downtime_h,
       CASE WHEN p.status = 'Under Maintenance'
            THEN 'Already in maintenance'
            ELSE 'Needs inspection' END           AS action
FROM   power_plant p
WHERE  EXISTS (SELECT 1 FROM energy_production ep
               WHERE  ep.plant_id = p.plant_id AND ep.downtime_hours > 100);
