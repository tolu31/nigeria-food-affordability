-- Nutrition reference for the basket items. Run order: 04, then 05.
-- Source: FAO/INFOODS Food Composition Table for Western Africa (WAFCT 2019), values per 100 g edible portion.
-- Groundnut edible portion: Maduako and Hamman (2004), Nigerian Journal of Technology 24(2): 12-18.
DROP VIEW IF EXISTS staging.v_basket_energy;
DROP TABLE IF EXISTS staging.nutrition_ref;
CREATE TABLE staging.nutrition_ref (
    ticker                text PRIMARY KEY,
    wafct_code            text NOT NULL,
    wafct_name            text NOT NULL,
    edible_portion        numeric(4,2) NOT NULL,
    kcal_per_100g_ep      numeric(6,1) NOT NULL,
    protein_g_per_100g_ep numeric(5,1) NOT NULL,
    g_per_piece           numeric(5,1),
    note                  text
);
INSERT INTO staging.nutrition_ref VALUES
('rice','01_036','Rice, white, polished, raw',1.00,351,6.8,NULL,'Imported white rice assumed polished'),
('beans','03_004','Cowpea, dry, raw',1.00,325,22.6,NULL,'Cowpea confirmed as the common Nigerian bean'),
('gari_fao','02_039','Cassava, grated, fermented, toasted without oil (white gari)',1.00,351,1.2,NULL,NULL),
('yam','02_034','Yam, tuber, combined cultivars, raw (Nigeria)',0.83,129,1.8,NULL,NULL),
('maize_fao','01_004','Maize, white, whole kernel, dry, raw',1.00,346,9.7,NULL,NULL),
('groundnuts','06_010','Groundnut, shelled, dried, raw',0.84,574,22.4,NULL,'Bought unshelled; 0.84 = 1 - shell weight / pod weight (0.227 g / 1.46 g), Maduako and Hamman 2004; range by variety 0.82 to 0.87'),
('fish','09_041; 09_018; 09_003','Tilapia, catfish and mackerel fillet, raw (equal-weight blend)',0.60,104.9,18.5,NULL,'Tilapia, catfish and titus are the most common fish; titus proxied by mackerel; equal shares assumed'),
('meat_beef','07_002','Beef meat, moderately fat, ca. 20% fat, raw',1.00,239,18.6,NULL,'Lean 5% entry would lower energy by about 36 kcal per day'),
('onions','04_018','Onion, fresh, raw',0.89,37,1.1,NULL,NULL),
('eggs','08_001','Egg, chicken, raw',0.87,150,13.5,55,'Weight per egg 55 g from a shop scale reading');
