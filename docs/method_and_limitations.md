# Method and limitations (updated 14 Dec 2026)

## Question
How many days of a basic staples basket does the Nigerian national minimum wage buy, for one adult and for a household, across Nigeria and over time? All figures are estimates. Scenarios are shown side by side, with no policy position.

## Basket (per adult per 30 days; quantities are the analyst's assumptions, not survey data)
| Item | Quantity | World Bank series | WAFCT entry (energy and protein per 100 g edible portion) |
|---|---|---|---|
| Rice (imported) | 5 kg | rice (2.8 kg pack) | 01_036 Rice, white, polished, raw |
| Beans | 3 kg | beans | 03_004 Cowpea, dry, raw (cowpea assumed) |
| Gari | 5 kg | gari_fao | 02_039 White gari |
| Yam | 5 kg | yam | 02_034 Yam, tuber, raw (edible portion 0.83) |
| White maize | 3 kg | maize_fao | 01_004 Maize, white, dry, raw |
| Groundnuts (unshelled) | 1 kg | groundnuts | 06_010 Groundnut, shelled (edible portion 0.84) |
| Fish | 1.5 kg | fish | Blend of 09_041, 09_018, 09_003 (tilapia, catfish, mackerel as a titus proxy; edible portion 0.60) |
| Beef | 1 kg | meat_beef | 07_002 Beef, moderately fat |
| Onions | 1.5 kg | onions | 04_018 Onion, fresh (edible portion 0.89) |
| Eggs | 15 pieces (55 g each) | eggs | 08_001 Egg, chicken, raw (edible portion 0.87) |

Left out on purpose: milk, goat meat, maize flour, millet, sorghum and the second rice series (rice_fao). The data has no cooking oil, tomatoes, pepper, sugar or salt, so this is not a nutritionally complete diet.

## Energy anchor
Energy and protein come from the FAO/INFOODS Food Composition Table for Western Africa (WAFCT 2019). The base basket gives 2,343.7 kcal and 69.9 g protein per adult per day. Results are scaled to a target of 2,500 kcal per day (low case 2,000, high case 3,000). The 2,500 kcal default is a round figure inside the ranges in published references (FAO/WHO/UNU energy requirements report); the exact citations are to be added before publication.
- Groundnut edible portion 0.84 = 1 - shell weight / pod weight (0.227 g / 1.46 g): Maduako and Hamman (2004), Nigerian Journal of Technology 24(2): 12-18. Clean research pods, so market lots may give slightly less.
- Egg weight 55 g is a single reading at a Lagos shop.

## Price sources and the three scenarios
1. World Bank Real Time Food Prices for Nigeria (catalogue 4503, version 2026-11-02). Prices are model-based estimates. The National Average row is the primary national figure ("as published"). It is the lower bound.
2. NBS Selected Food Price Watch, May 2026 (national and zone averages). NBS has no usable yam or groundnut price, so those two use the World Bank price in the NBS scenario.
3. Calibrated series: each World Bank item series multiplied by (NBS price / World Bank price in May 2026). Factors: fish 6.85, beans 1.64, onions 1.48, rice 1.31, beef 1.29, maize 1.13, gari 1.12, eggs 0.94, yam 1.00, groundnuts 1.00. This keeps the World Bank trend and fixes the level; it assumes the ratio stays constant over time.

## Headline results (National Average row; one adult; 2,500 kcal; N70,000)
| Month | Basket cost, published | Basket cost, calibrated | Days, published | Days, calibrated |
|---|---|---|---|---|
| Jul 2024 | N41,378 | N57,463 | 50.8 | 36.5 |
| Oct 2026 | N35,277 | N52,453 | 59.5 | 40.0 |

- From Jul 2024 to Oct 2026 the basket cost fell 14.7% (published) or 8.7% (calibrated). It rose to a peak in Jan 2025 first. Grain items fell (gari -56%, beans -46%, maize -40%, rice -25%) while beef (+54%), eggs (+44%) and fish (+51%) rose, on the as-published series.
- N70,000 covers about 29.8 / 20.0 days for 2 adults, 14.9 / 10.0 days for 4 people and 9.9 / 6.7 days for 6 people (published / calibrated).
- Wage needed for a 30-day basket: 1 adult N35,277 to N52,453; 2 people N70,554 to N104,906; 4 people N141,108 to N209,812; 6 people N211,661 to N314,718.
- Places, Oct 2026 (published): the South South and South East zone rows are the costliest (N39,963 and N39,352), the North West the cheapest (N31,658). By state, Abia, Borno, Adamawa and Gombe are highest and Kebbi, Oyo and Sokoto lowest. Every place fell between Jul 2024 and Oct 2026 (-9.4% Adamawa to -22.0% Oyo).

## Data quality findings
- The file has 74 series. Eight are not ordinary markets (five zone rows, Kano State (1), Market Average, National Average). The "Market Average" series is identical to the Abia series in all 3,824 item-months, so it is flagged as a duplicate and excluded from comparisons.
- 53 of the 74 series are in Borno, Yobe and Adamawa. This follows the WFP market network (the same 14 states). A plain average of all markets would be dominated by the North East, so it is not used.
- The quality columns (data coverage, spatial interpolation flag) are identical for all series and cannot be used to filter or weight.
- WFP observed prices stop in Jan 2023 for Lagos, Kano and most states (only Borno and Yobe run to Nov 2026). For Jan 2023 the World Bank values match WFP within about 3% (Kano maize +14%). WFP is an input to the World Bank model, so this is not an independent test.
- Against NBS (May 2026) the World Bank values are lower on every comparable item (about 11% to 39%). The World Bank fish value (about N961/kg) is far below spot checks in Ikotun, Lagos in Nov 2026 (sardine N3,000, catfish N3,300, tilapia N4,500 and up, titus N13,500 per kg) and below NBS.
- Nov 2026 is provisional; Oct 2026 is the last complete month.
- Spot check in one Lagos shop: garri and white maize within about 3% of the dataset; yellow maize dearer.
- The World Bank zone rows are single-point series, not averages of markets, and there is no North East zone row.

## Minimum wage context
The N70,000 national minimum wage was agreed on 18 July 2024 and signed on 29 July 2024; some sources say it was backdated to 1 May 2024. In June 2026 the government signalled a review. July 2024 is used as the baseline month. No position is taken on any wage level.

## Limitations
- Prices are modelled estimates, not observed prices; results are associations, not causes.
- The basket quantities and the 2,500 kcal target are assumptions. The basket is fixed, so the results do not show how households change what they buy.
- Household members are assumed to eat the same basket as an adult, and the whole wage is assumed to go on this basket.
- The calibrated series uses a one-month NBS ratio and probably understates fish after the June 2026 jump in titus prices.
- No non-food costs, no cooking fuel and no oil, vegetables, sugar or salt.

## Sources
World Bank Microdata Library, Nigeria Real Time Food Prices (catalogue 4503). NBS Selected Food Price Watch, May 2026. WFP food prices for Nigeria (HDX). FAO/INFOODS West African Food Composition Table 2019. Maduako and Hamman (2004). Lagos State price tracker (Nov 2026), used only as a spot check.

## Update 14 Dec 2026
- Final results and the report are in the README, the PDF in reports/ and the page images in visuals/.
- Sources, citations and terms are listed in the README and in docs/data_source.md. The WFP data are published under CC BY-IGO; the NBS and FAO terms should be read before reuse.
- The World Bank beans series is labelled "Beans (red)"; the basket uses the WAFCT cowpea entry (cowpea assumed).
- The gap between the Published (-14.7%) and Calibrated (-8.7%) change comes from the item factors above, mainly fish.
