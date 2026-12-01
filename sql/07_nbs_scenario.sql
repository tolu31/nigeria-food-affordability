-- NBS Selected Food Price Watch, May 2026: national average prices used as a second price source.
-- Prices are naira per kg, except eggs (naira per egg). Yam and shelled groundnuts are left out on purpose:
-- NBS yam looks like a per-tuber price and NBS has no shelled or in-shell groundnut price, so those two items use the World Bank price.
DROP TABLE IF EXISTS staging.price_nbs_may26;
CREATE TABLE staging.price_nbs_may26 (
    ticker         text PRIMARY KEY,
    nbs_item       text NOT NULL,
    price_per_unit numeric(10,2) NOT NULL,
    unit           text NOT NULL,
    note           text
);
INSERT INTO staging.price_nbs_may26 VALUES
('rice','Rice Long-Grained (Imported)',2245.70,'kg',NULL),
('beans','Beans Brown, sold loose',1344.93,'kg',NULL),
('gari_fao','Garri white, sold loose',813.24,'kg',NULL),
('maize_fao','Maize (Corn) Grains (White) sold loose',815.83,'kg','Unit not shown in the report, treated as kg'),
('fish','Average of tilapia 5894.84, cat fresh fish 6118.83 and titus frozen 7739.31',6584.33,'kg','Units not shown in the report, treated as kg'),
('meat_beef','Beef Boneless',7171.41,'kg',NULL),
('onions','Onions, fresh (onion bulb)',1180.01,'kg',NULL),
('eggs','Agric hen eggs, crate of 30 pieces divided by 30',204.97,'pcs','6,149.18 divided by 30; the single-egg price is 261.14');

-- Three-way comparison for May 2026, one adult, scaled to 2,500 kcal, N70,000 wage.
WITH pw AS (
  SELECT ticker, AVG(price_per_kg) AS kg, AVG(price_per_piece) AS pc
  FROM staging.food_prices_long
  WHERE state = 'National Average' AND price_date = DATE '2026-05-01'
  GROUP BY ticker),
pr AS (
  SELECT b.ticker, b.qty_per_30d AS q,
         CASE WHEN b.qty_unit = 'kg' THEN pw.kg ELSE pw.pc END AS wb_price,
         n.price_per_unit AS nbs_price
  FROM staging.basket_ref b
  JOIN pw USING (ticker)
  LEFT JOIN staging.price_nbs_may26 n USING (ticker)),
s AS (
  SELECT SUM(q * wb_price) AS wb_cost,
         SUM(q * COALESCE(nbs_price, wb_price)) AS nbs_cost,
         SUM(q * CASE WHEN ticker = 'fish' THEN wb_price ELSE COALESCE(nbs_price, wb_price) END) AS nbs_cost_wb_fish
  FROM pr)
SELECT 'World Bank prices' AS scenario,
       ROUND(wb_cost) AS base_cost,
       ROUND(wb_cost * 2500 / e.kcal_per_day) AS cost_2500kcal,
       ROUND(70000.0 / (wb_cost * 2500 / e.kcal_per_day) * 30, 1) AS days_70k_1_adult
FROM s CROSS JOIN staging.v_basket_energy e
UNION ALL
SELECT 'NBS prices (yam, groundnuts at World Bank)', ROUND(nbs_cost),
       ROUND(nbs_cost * 2500 / e.kcal_per_day),
       ROUND(70000.0 / (nbs_cost * 2500 / e.kcal_per_day) * 30, 1)
FROM s CROSS JOIN staging.v_basket_energy e
UNION ALL
SELECT 'NBS prices but fish at World Bank price', ROUND(nbs_cost_wb_fish),
       ROUND(nbs_cost_wb_fish * 2500 / e.kcal_per_day),
       ROUND(70000.0 / (nbs_cost_wb_fish * 2500 / e.kcal_per_day) * 30, 1)
FROM s CROSS JOIN staging.v_basket_energy e;
