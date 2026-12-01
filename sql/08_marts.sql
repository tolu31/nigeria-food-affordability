-- Marts for the basket analysis. Run after 02 to 05.
CREATE SCHEMA IF NOT EXISTS marts;
DROP TABLE IF EXISTS marts.fact_basket_item_cost;
DROP TABLE IF EXISTS marts.dim_geo;
DROP TABLE IF EXISTS marts.dim_date;

CREATE TABLE marts.dim_geo AS
WITH z(state, zone) AS (VALUES
  ('Abia','South East'),('Adamawa','North East'),('Borno','North East'),('Gombe','North East'),
  ('Jigawa','North West'),('Kaduna','North West'),('Kano','North West'),('Katsina','North West'),
  ('Kebbi','North West'),('Lagos','South West'),('Oyo','South West'),('Sokoto','North West'),
  ('Yobe','North East'),('Zamfara','North West'),('Kano State (1)','North West')),
g AS (SELECT DISTINCT geo_id, state, lga, market, lat, lon FROM staging.food_prices_long)
SELECT g.geo_id,
       CASE WHEN g.state LIKE 'Geopolitical%' THEN g.market || ' (zone row)' ELSE g.market END AS geo_name,
       CASE WHEN g.state = 'National Average' THEN 'National average'
            WHEN g.state = 'Market Average'   THEN 'All-market average'
            WHEN g.state LIKE 'Geopolitical%' THEN 'Zone row'
            ELSE 'Market' END AS geo_type,
       CASE WHEN g.state LIKE 'Geopolitical%' THEN g.market ELSE z.zone END AS zone,
       CASE WHEN g.state IN ('National Average','Market Average') OR g.state LIKE 'Geopolitical%' THEN NULL
            WHEN g.state = 'Kano State (1)' THEN 'Kano'
            ELSE g.state END AS state,
       g.lat, g.lon
FROM g LEFT JOIN z ON z.state = g.state;
ALTER TABLE marts.dim_geo ADD PRIMARY KEY (geo_id);

CREATE TABLE marts.dim_date AS
SELECT d::date AS price_date,
       EXTRACT(YEAR FROM d)::int AS year,
       EXTRACT(MONTH FROM d)::int AS month,
       to_char(d, 'Mon YYYY') AS month_label,
       (d = DATE '2026-11-01') AS is_provisional
FROM generate_series(DATE '2007-01-01', DATE '2026-11-01', INTERVAL '1 month') AS d;
ALTER TABLE marts.dim_date ADD PRIMARY KEY (price_date);

CREATE TABLE marts.fact_basket_item_cost AS
SELECT f.geo_id, f.price_date, f.ticker,
       b.qty_per_30d * CASE WHEN b.qty_unit = 'kg' THEN f.price_per_kg ELSE f.price_per_piece END AS cost_ngn
FROM staging.food_prices_long f
JOIN staging.basket_ref b USING (ticker);
ALTER TABLE marts.fact_basket_item_cost ADD PRIMARY KEY (geo_id, price_date, ticker);

-- Checks: expect 74 geos, 239 months, 176860 fact rows, 0 null costs, and 33071 for the National Average in Oct 2026.
SELECT (SELECT count(*) FROM marts.dim_geo)  AS geos,
       (SELECT count(*) FROM marts.dim_date) AS months,
       count(*)                              AS fact_rows,
       count(*) FILTER (WHERE cost_ngn IS NULL) AS null_costs,
       (SELECT ROUND(SUM(cost_ngn)) FROM marts.fact_basket_item_cost
         WHERE price_date = DATE '2026-10-01'
           AND geo_id = (SELECT geo_id FROM marts.dim_geo WHERE geo_type = 'National average')) AS oct26_national_total
FROM marts.fact_basket_item_cost;


--- the first trend (since the 2024 wage)
WITH m AS (
  SELECT f.price_date, SUM(f.cost_ngn) AS base_cost
  FROM marts.fact_basket_item_cost f
  JOIN marts.dim_geo g USING (geo_id)
  WHERE g.geo_type = 'National average'
    AND f.price_date IN (DATE '2024-07-01', DATE '2024-10-01', DATE '2025-01-01', DATE '2025-04-01',
                         DATE '2025-07-01', DATE '2025-10-01', DATE '2026-01-01', DATE '2026-04-01',
                         DATE '2026-07-01', DATE '2026-10-01')
  GROUP BY f.price_date)
SELECT to_char(price_date, 'Mon YYYY') AS month,
       ROUND(base_cost * 2500 / e.kcal_per_day) AS cost_2500kcal,
       ROUND(70000.0 / (base_cost * 2500 / e.kcal_per_day) * 30, 1) AS days_70k_1_adult,
       ROUND((base_cost / FIRST_VALUE(base_cost) OVER (ORDER BY price_date) - 1) * 100, 1) AS pct_vs_jul_2024
FROM m CROSS JOIN staging.v_basket_energy e
ORDER BY price_date;


--- which items drive the change
SELECT COALESCE(b.item_label, 'TOTAL') AS item,
       ROUND(SUM(f.cost_ngn) FILTER (WHERE f.price_date = DATE '2024-07-01')) AS jul_2024,
       ROUND(SUM(f.cost_ngn) FILTER (WHERE f.price_date = DATE '2025-04-01')) AS apr_2025,
       ROUND(SUM(f.cost_ngn) FILTER (WHERE f.price_date = DATE '2026-07-01')) AS jul_2026,
       ROUND(SUM(f.cost_ngn) FILTER (WHERE f.price_date = DATE '2026-10-01')) AS oct_2026,
       ROUND(SUM(f.cost_ngn) FILTER (WHERE f.price_date = DATE '2026-10-01')
           - SUM(f.cost_ngn) FILTER (WHERE f.price_date = DATE '2024-07-01')) AS change_jul24_oct26
FROM marts.fact_basket_item_cost f
JOIN marts.dim_geo g USING (geo_id)
JOIN staging.basket_ref b USING (ticker)
WHERE g.geo_type = 'National average'
  AND f.price_date IN (DATE '2024-07-01', DATE '2025-04-01', DATE '2026-07-01', DATE '2026-10-01')
GROUP BY ROLLUP (b.item_label)
ORDER BY GROUPING(b.item_label), 6 DESC;

-- Fix: the "Market Average" series is identical to Abia in all 3,824 item-months, so it is flagged and excluded from comparisons.
UPDATE marts.dim_geo SET geo_type = 'Duplicate series (excluded)' WHERE geo_type = 'All-market average';
