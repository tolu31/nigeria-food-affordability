-- Basket definition: quantities per adult per 30 days.
-- The quantities are assumptions (see docs); energy and protein come from staging.nutrition_ref.
DROP VIEW IF EXISTS staging.v_basket_energy;
DROP TABLE IF EXISTS staging.basket_ref;
CREATE TABLE staging.basket_ref (
    ticker      text PRIMARY KEY,
    item_label  text NOT NULL,
    qty_per_30d numeric(8,2) NOT NULL,
    qty_unit    text NOT NULL CHECK (qty_unit IN ('kg','pcs')),
    note        text
);
INSERT INTO staging.basket_ref VALUES
('rice','Rice (imported)',5,'kg',NULL),
('beans','Beans (cowpea)',3,'kg',NULL),
('gari_fao','Gari (white)',5,'kg',NULL),
('yam','Yam',5,'kg',NULL),
('maize_fao','Maize (white)',3,'kg',NULL),
('groundnuts','Groundnuts (unshelled)',1,'kg',NULL),
('fish','Fish (tilapia, catfish, titus)',1.5,'kg',NULL),
('meat_beef','Beef',1,'kg',NULL),
('onions','Onions',1.5,'kg',NULL),
('eggs','Eggs',15,'pcs','Priced per piece, not per kg');

CREATE VIEW staging.v_basket_energy AS
SELECT ROUND(SUM(w.grams * n.edible_portion / 100 * n.kcal_per_100g_ep) / 30, 1)        AS kcal_per_day,
       ROUND(SUM(w.grams * n.edible_portion / 100 * n.protein_g_per_100g_ep) / 30, 1)   AS protein_g_per_day
FROM (SELECT b.ticker,
             CASE WHEN b.qty_unit = 'kg' THEN b.qty_per_30d * 1000
                  ELSE b.qty_per_30d * n2.g_per_piece END AS grams
      FROM staging.basket_ref b
      JOIN staging.nutrition_ref n2 USING (ticker)) w
JOIN staging.nutrition_ref n USING (ticker);


--- Query 2
SELECT * FROM staging.v_basket_energy;


--- 3. Updating the database
UPDATE staging.nutrition_ref
SET edible_portion = 0.84,
    note = 'Bought unshelled; 0.84 = 1 - shell weight / pod weight (0.227 g / 1.46 g), Maduako and Hamman 2004; range by variety 0.82 to 0.87'
WHERE ticker = 'groundnuts';
SELECT * FROM staging.v_basket_energy;


---4. the first cost result
WITH p AS (
  SELECT ticker, AVG(price_per_kg) AS price_per_kg, AVG(price_per_piece) AS price_per_piece
  FROM staging.food_prices_long
  WHERE state = 'National Average' AND price_date = DATE '2026-10-01'
  GROUP BY ticker),
c AS (
  SELECT b.item_label,
         b.qty_per_30d * CASE WHEN b.qty_unit = 'kg' THEN p.price_per_kg ELSE p.price_per_piece END AS cost
  FROM staging.basket_ref b JOIN p USING (ticker))
SELECT item_label, ROUND(cost) AS cost_ngn FROM c
UNION ALL
SELECT 'TOTAL (base quantities)', ROUND(SUM(cost)) FROM c
UNION ALL
SELECT 'TOTAL scaled to 2,500 kcal', ROUND(SUM(c.cost) * 2500 / e.kcal_per_day) FROM c CROSS JOIN staging.v_basket_energy e GROUP BY e.kcal_per_day
UNION ALL
SELECT 'Days of basket for N70,000 (1 adult)', ROUND(70000.0 / (SUM(c.cost) * 2500 / e.kcal_per_day) * 30, 1) FROM c CROSS JOIN staging.v_basket_energy e GROUP BY e.kcal_per_day;
