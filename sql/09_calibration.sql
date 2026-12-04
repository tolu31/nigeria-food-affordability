-- Calibration of the World Bank item prices to NBS May 2026 levels (run after 08_marts.sql; rerun this file after any rerun of 08).
-- factor = NBS price / World Bank National Average price in May 2026, per basket unit; yam and groundnuts have no NBS price, so factor = 1.
-- Assumption: the ratio stays constant over time (the World Bank trend is kept, only the level changes).
DROP TABLE IF EXISTS marts.calibration_factor;
CREATE TABLE marts.calibration_factor AS
WITH pw AS (
  SELECT ticker,
         AVG(CASE WHEN ticker = 'eggs' THEN price_per_piece ELSE price_per_kg END) AS wb_price
  FROM staging.food_prices_long
  WHERE state = 'National Average' AND price_date = DATE '2026-05-01'
  GROUP BY ticker)
SELECT b.ticker, b.item_label, ROUND(pw.wb_price, 2) AS wb_price_may26, n.price_per_unit AS nbs_price_may26,
       COALESCE(n.price_per_unit / pw.wb_price, 1.0) AS factor
FROM staging.basket_ref b
JOIN pw USING (ticker)
LEFT JOIN staging.price_nbs_may26 n USING (ticker);

ALTER TABLE marts.fact_basket_item_cost DROP COLUMN IF EXISTS cost_calibrated;
ALTER TABLE marts.fact_basket_item_cost ADD COLUMN cost_calibrated numeric;
UPDATE marts.fact_basket_item_cost f
SET cost_calibrated = f.cost_ngn * c.factor
FROM marts.calibration_factor c
WHERE f.ticker = c.ticker;

-- Comparison: published vs calibrated, one adult, scaled to 2,500 kcal, N70,000 wage. May 2026 must equal the NBS scenario (55569, 37.8 days).
SELECT to_char(f.price_date, 'Mon YYYY') AS month,
       ROUND(SUM(f.cost_ngn) * 2500 / e.kcal_per_day)         AS published_2500kcal,
       ROUND(SUM(f.cost_calibrated) * 2500 / e.kcal_per_day)  AS calibrated_2500kcal,
       ROUND(70000.0 / (SUM(f.cost_ngn) * 2500 / e.kcal_per_day) * 30, 1)         AS days_published,
       ROUND(70000.0 / (SUM(f.cost_calibrated) * 2500 / e.kcal_per_day) * 30, 1)  AS days_calibrated
FROM marts.fact_basket_item_cost f
JOIN marts.dim_geo g USING (geo_id)
CROSS JOIN staging.v_basket_energy e
WHERE g.geo_type = 'National average'
  AND f.price_date IN (DATE '2024-07-01', DATE '2024-10-01', DATE '2025-01-01', DATE '2025-04-01', DATE '2025-07-01',
                       DATE '2025-10-01', DATE '2026-01-01', DATE '2026-04-01', DATE '2026-05-01', DATE '2026-07-01',
                       DATE '2026-10-01')
GROUP BY f.price_date, e.kcal_per_day
ORDER BY f.price_date;



--- checking the factors
SELECT item_label, wb_price_may26, nbs_price_may26, ROUND(factor, 2) AS factor FROM marts.calibration_factor ORDER BY factor DESC;


--- which places are most expensive (October 2026)
WITH s AS (
  SELECT g.geo_type,
         CASE WHEN g.geo_type = 'National average' THEN 'National Average'
              ELSE COALESCE(g.state, g.geo_name) END AS place,
         g.geo_id,
         SUM(f.cost_ngn) AS cost_pub,
         SUM(f.cost_calibrated) AS cost_cal
  FROM marts.fact_basket_item_cost f
  JOIN marts.dim_geo g USING (geo_id)
  WHERE f.price_date = DATE '2026-10-01'
  GROUP BY g.geo_type, 2, g.geo_id)
SELECT geo_type, place, COUNT(*) AS series,
       ROUND(AVG(cost_pub) * 2500 / e.kcal_per_day) AS published_2500kcal,
       ROUND(AVG(cost_cal) * 2500 / e.kcal_per_day) AS calibrated_2500kcal,
       ROUND(70000.0 / (AVG(cost_pub) * 2500 / e.kcal_per_day) * 30, 1) AS days_published
FROM s CROSS JOIN staging.v_basket_energy e
GROUP BY geo_type, place, e.kcal_per_day
ORDER BY geo_type, published_2500kcal DESC;



--- the fastest-rising places (Jul 2024 to Oct 2026)
WITH s AS (
  SELECT CASE WHEN g.geo_type = 'National average' THEN 'National Average'
              ELSE COALESCE(g.state, g.geo_name) END AS place,
         g.geo_type, f.geo_id, f.price_date, SUM(f.cost_ngn) AS cost
  FROM marts.fact_basket_item_cost f
  JOIN marts.dim_geo g USING (geo_id)
  WHERE f.price_date IN (DATE '2024-07-01', DATE '2026-10-01')
  GROUP BY 1, 2, 3, 4),
a AS (
  SELECT geo_type, place, price_date, AVG(cost) AS cost FROM s GROUP BY geo_type, place, price_date)
SELECT geo_type, place,
       ROUND(MAX(cost) FILTER (WHERE price_date = DATE '2024-07-01') * 2500 / e.kcal_per_day) AS jul_2024,
       ROUND(MAX(cost) FILTER (WHERE price_date = DATE '2026-10-01') * 2500 / e.kcal_per_day) AS oct_2026,
       ROUND((MAX(cost) FILTER (WHERE price_date = DATE '2026-10-01')
            / MAX(cost) FILTER (WHERE price_date = DATE '2024-07-01') - 1) * 100, 1) AS pct_change
FROM a CROSS JOIN staging.v_basket_energy e
GROUP BY geo_type, place, e.kcal_per_day
ORDER BY pct_change DESC;


