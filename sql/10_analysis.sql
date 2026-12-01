-- Days of basket for four wage levels and four household sizes (National Average, Oct 2026, 2,500 kcal per adult-equivalent),
-- and the wage needed to buy a 30-day basket. Household members are assumed to eat the same basket as one adult.
WITH c AS (
  SELECT SUM(f.cost_ngn) * 2500 / e.kcal_per_day AS pub,
         SUM(f.cost_calibrated) * 2500 / e.kcal_per_day AS cal
  FROM marts.fact_basket_item_cost f
  JOIN marts.dim_geo g USING (geo_id)
  CROSS JOIN staging.v_basket_energy e
  WHERE g.geo_type = 'National average' AND f.price_date = DATE '2026-10-01'
  GROUP BY e.kcal_per_day),
w(wage) AS (VALUES (70000), (100000), (150000), (300000)),
h(size) AS (VALUES (1), (2), (4), (6))
SELECT 'Days of basket' AS metric, w.wage, h.size AS household,
       ROUND(w.wage::numeric / (c.pub * h.size) * 30, 1) AS published,
       ROUND(w.wage::numeric / (c.cal * h.size) * 30, 1) AS calibrated
FROM w CROSS JOIN h CROSS JOIN c
UNION ALL
SELECT 'Wage needed for 30 days (N)', NULL, h.size, ROUND(c.pub * h.size), ROUND(c.cal * h.size)
FROM h CROSS JOIN c
ORDER BY 1, 2, 3;
