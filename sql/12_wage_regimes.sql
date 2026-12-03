-- Legal national minimum wage in force by month (legal minimum, not pay received; month-level dates).
DROP TABLE IF EXISTS marts.dim_wage_regime;
CREATE TABLE marts.dim_wage_regime (
    regime     text PRIMARY KEY,
    wage_ngn   integer NOT NULL,
    start_date date NOT NULL,
    end_date   date NOT NULL,
    note       text
);
INSERT INTO marts.dim_wage_regime VALUES
('N18,000 (2011 Act)', 18000, DATE '2011-08-01', DATE '2019-03-01', 'Implementation varied across states and employers'),
('N30,000 (2019 Act)', 30000, DATE '2019-04-01', DATE '2024-06-01', 'Signed 18 April 2019'),
('N70,000 (2024 Act)', 70000, DATE '2024-07-01', DATE '2099-12-01', 'Signed 29 July 2024; under review in 2026');

-- Test: days of the basket the wage in force bought, one adult, January and July of each year from 2017, plus Oct 2026.
WITH m AS (
  SELECT f.price_date, SUM(f.cost_ngn) AS pub, SUM(f.cost_calibrated) AS cal
  FROM marts.fact_basket_item_cost f
  JOIN marts.dim_geo g USING (geo_id)
  WHERE g.geo_type = 'National average'
    AND f.price_date >= DATE '2017-01-01'
    AND (EXTRACT(MONTH FROM f.price_date) IN (1, 7) OR f.price_date = DATE '2026-10-01')
  GROUP BY f.price_date)
SELECT to_char(m.price_date, 'Mon YYYY') AS month, w.wage_ngn,
       ROUND(m.pub * 2500 / e.kcal_per_day) AS cost_2500kcal_published,
       ROUND(w.wage_ngn::numeric / (m.pub * 2500 / e.kcal_per_day) * 30, 1) AS days_published,
       ROUND(w.wage_ngn::numeric / (m.cal * 2500 / e.kcal_per_day) * 30, 1) AS days_calibrated
FROM m
JOIN marts.dim_wage_regime w ON m.price_date BETWEEN w.start_date AND w.end_date
CROSS JOIN staging.v_basket_energy e
ORDER BY m.price_date;
