-- Monthly cost of the basket at World Bank National Average prices for one month, one adult.
-- Change the date in the WHERE clause to look at another month.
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
