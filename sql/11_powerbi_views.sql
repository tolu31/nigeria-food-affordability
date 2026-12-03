-- Views read by Power BI. Run after 08_marts.sql and 09_calibration.sql.
-- Cost columns are rounded to 2 decimals because Power BI cannot hold the long decimal tails of the calibrated costs.
DROP VIEW IF EXISTS marts.v_item_cost;
DROP VIEW IF EXISTS marts.v_basket_geo_month;
DROP VIEW IF EXISTS marts.v_geo;
DROP VIEW IF EXISTS marts.v_energy;
DROP VIEW IF EXISTS marts.v_date;

CREATE VIEW marts.v_geo AS
SELECT geo_id,
       CASE WHEN geo_type = 'National average' THEN 'National Average'
            WHEN geo_type = 'Zone row' THEN geo_name
            ELSE COALESCE(state, geo_name) END AS place,
       geo_type, zone, state
FROM marts.dim_geo
WHERE geo_type <> 'Duplicate series (excluded)';

CREATE VIEW marts.v_basket_geo_month AS
SELECT f.geo_id, f.price_date,
       ROUND(SUM(f.cost_ngn), 2)        AS base_cost_published,
       ROUND(SUM(f.cost_calibrated), 2) AS base_cost_calibrated
FROM marts.fact_basket_item_cost f
JOIN marts.v_geo g USING (geo_id)
GROUP BY f.geo_id, f.price_date;

CREATE VIEW marts.v_item_cost AS
SELECT f.geo_id, f.price_date, b.item_label,
       ROUND(f.cost_ngn, 2)        AS cost_published,
       ROUND(f.cost_calibrated, 2) AS cost_calibrated
FROM marts.fact_basket_item_cost f
JOIN marts.v_geo g USING (geo_id)
JOIN staging.basket_ref b USING (ticker);

CREATE VIEW marts.v_energy AS
SELECT ROUND(kcal_per_day, 1) AS kcal_per_day, ROUND(protein_g_per_day, 1) AS protein_g_per_day
FROM staging.v_basket_energy;

CREATE VIEW marts.v_date AS
SELECT price_date, year, month, month_label, is_provisional FROM marts.dim_date;

-- Check: expect 73 places, 17447 geo-month rows, 174470 item rows, 1 energy row.
SELECT (SELECT count(*) FROM marts.v_geo)             AS places,
       (SELECT count(*) FROM marts.v_basket_geo_month) AS geo_month_rows,
       (SELECT count(*) FROM marts.v_item_cost)        AS item_rows,
       (SELECT count(*) FROM marts.v_energy)           AS energy_rows;
