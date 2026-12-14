# Can a Nigerian worker afford to eat?

A SQL and Power BI analysis of how many days of a staples basket the national minimum wage (N70,000 a month) buys, by market and month. The basket is costed from modelled World Bank food prices, and the same series is also scaled to NBS price levels as a cross-check.

Full report: [PDF](reports/nigeria_food_affordability_report.pdf)

![Overview page](visuals/01_overview.png)

## Headline

National Average, October 2026, one adult, a fixed basket of 10 staples scaled to 2,500 kcal a day, one month (30 days) of food:

| | Published (lower bound) | Calibrated |
|---|---|---|
| Basket cost for 30 days | N35,277 | N52,453 |
| Days of the basket that N70,000 buys | 59.5 | 40.0 |

- The Published basket cost fell 14.7% between July 2024 and October 2026.
- For a household of 4 eating like adults, N70,000 covers about 10 to 15 days of the basket (10.0 days Calibrated, 14.9 days Published), if the whole wage were spent on it.
- Prices are modelled estimates, not observations. The truth is likely between the two series. Results are associations, not causes.

## What drove the change

National Average, Published series, one adult, 2,500 kcal a day, N per 30 days. Between July 2024 and October 2026 the basket fell by N6,101, from N41,378 to N35,277. The ten items moved in opposite directions:

| Item | Jul 2024 (N) | Oct 2026 (N) | Change (N) | Change (%) |
|---|---|---|---|---|
| Gari (white) | 6,143 | 2,720 | -3,423 | -55.7 |
| Rice (imported) | 10,800 | 8,109 | -2,691 | -24.9 |
| Beans (cowpea) | 4,870 | 2,611 | -2,259 | -46.4 |
| Maize (white) | 3,294 | 1,966 | -1,328 | -40.3 |
| Groundnuts (unshelled) | 1,617 | 1,522 | -94 | -5.8 |
| Yam | 5,877 | 5,858 | -19 | -0.3 |
| Onions | 1,363 | 1,355 | -7 | -0.5 |
| Fish | 1,157 | 1,744 | +587 | +50.7 |
| Eggs | 2,379 | 3,425 | +1,045 | +43.9 |
| Beef | 3,878 | 5,966 | +2,089 | +53.9 |
| **Total** | **41,378** | **35,277** | **-6,101** | **-14.7** |

- Four staples (gari, rice, beans and maize) became cheaper, together by about N9,700.
- Beef, eggs and fish became dearer, together by about N3,700.
- Groundnuts, yam and onions barely moved.
- Item rows are rounded to the naira, so they can differ from the total by N1 or N2.
- This shows what the modelled prices say, not why prices moved.

## Where is the basket dearest?

Published series, October 2026, one adult, 2,500 kcal a day. Each state is the average of the markets in the data for that state, so states with more markets are better covered.

| State | Markets averaged | Basket cost, 30 days (N) | Days N70,000 buys | Change since Jul 2024 (%) |
|---|---|---|---|---|
| Abia | 1 | 39,825 | 52.7 | -15.1 |
| Borno | 28 | 39,539 | 53.1 | -10.1 |
| Adamawa | 7 | 38,047 | 55.2 | -9.4 |
| Gombe | 1 | 37,520 | 56.0 | -14.4 |
| Lagos | 1 | 35,335 | 59.4 | -18.9 |
| Yobe | 18 | 34,524 | 60.8 | -15.8 |
| Kaduna | 2 | 31,834 | 66.0 | -16.2 |
| Kano | 2 | 31,183 | 67.3 | -16.1 |
| Katsina | 2 | 31,155 | 67.4 | -12.6 |
| Jigawa | 1 | 31,099 | 67.5 | -18.9 |
| Zamfara | 1 | 30,279 | 69.4 | -17.4 |
| Sokoto | 1 | 30,053 | 69.9 | -13.2 |
| Oyo | 1 | 29,183 | 72.0 | -22.0 |
| Kebbi | 1 | 29,114 | 72.1 | -16.8 |
| **National average** | | **35,277** | **59.5** | **-14.7** |

- The dearest basket is in Abia (N39,825) and the cheapest in Kebbi (N29,114). Abia's is N10,711, or about 37%, higher. N70,000 covers 52.7 days in Abia and 72.1 days in Kebbi.
- The basket cost fell in every place, by between 9.4% (Adamawa) and 22.0% (Oyo).
- Coverage differs a lot: Borno is averaged over 28 markets, Yobe over 18 and Adamawa over 7, while most other states rest on 1 or 2. Single-market states reflect one market and should be read with care.
- The data also holds zone-level rows (shown on the Places page). They are left out of this table.
- These are modelled prices for one month. They are not a ranking of living standards.

## Scenarios: wage and household size

National Average, October 2026, 2,500 kcal per adult per day. Every household member is assumed to eat like an adult, and the whole wage is assumed to be spent on this basket. N70,000 is the legal minimum wage since July 2024. The other wages are illustrative scenarios, not forecasts, and this project takes no position on what any wage should be.

### Days of the basket a monthly wage buys

Published (lower bound):

| Monthly wage (N) | 1 person | 2 people | 4 people | 6 people |
|---|---|---|---|---|
| 70,000 | 59.5 | 29.8 | 14.9 | 9.9 |
| 100,000 | 85.0 | 42.5 | 21.3 | 14.2 |
| 150,000 | 127.6 | 63.8 | 31.9 | 21.3 |
| 300,000 | 255.1 | 127.6 | 63.8 | 42.5 |

Calibrated:

| Monthly wage (N) | 1 person | 2 people | 4 people | 6 people |
|---|---|---|---|---|
| 70,000 | 40.0 | 20.0 | 10.0 | 6.7 |
| 100,000 | 57.2 | 28.6 | 14.3 | 9.5 |
| 150,000 | 85.8 | 42.9 | 21.4 | 14.3 |
| 300,000 | 171.6 | 85.8 | 42.9 | 28.6 |

### Wage needed to cover 30 days of the basket

| People in household | Published (N per month) | Calibrated (N per month) |
|---|---|---|
| 1 | 35,277 | 52,453 |
| 2 | 70,554 | 104,906 |
| 4 | 141,108 | 209,812 |
| 6 | 211,661 | 314,718 |

- For one adult, the basket takes about half of N70,000 on the Published series and about three quarters on the Calibrated series.
- A household of 4 needs about 2.0 times N70,000 (Published) to 3.0 times N70,000 (Calibrated) to cover 30 days.
- Wages in the second table can differ from the first table by N1 because of rounding.

## Recommendations

How to use these results:

- Read Published and Calibrated as a range, not as two competing answers. Published is the lower bound. Neither source is treated as the truth.
- Compare places and months with care. Single-market states (most of them) reflect one market, and the national figure is the World Bank National Average row, whose construction is not fully documented in the files used here.
- Check any figure against current local prices before relying on it. A spot check in one Lagos shop (Nov 2026) found garri and white maize within about 3% of the dataset, but fish prices were far above it.

Next steps for the project:

- Add the items the data lacks (cooking oil, vegetables, sugar, salt) as a flagged add-on.
- Recalibrate to NBS each month as new releases appear, instead of using one month (May 2026).
- Add a basket builder page so a reader can change quantities.
- Confirm how the World Bank National Average row is built, and add the FAO/WHO energy references for the 2,500 kcal target.

## Limitations

- Prices are modelled estimates, not observed prices. The World Bank documentation lists data coverage of 6.77% to 28.76% per item, with missing values imputed by a model. Results are associations, not causes.
- Against NBS (May 2026) the World Bank values are lower on every comparable item, by about 11% to 39%. World Bank fish (about N961 per kg) is far below NBS fish (N5,900 to N7,400); it may be a different product, which is not confirmed.
- The Calibrated series multiplies each World Bank item by its own fixed factor (fish 6.85, beans 1.64, onions 1.48, rice 1.31, beef 1.29, maize 1.13, gari 1.12, eggs 0.94, yam and groundnuts 1.00), taken from one month (May 2026). It assumes the ratio stays constant over time. Fish, which became dearer, weighs far more in the Calibrated basket than in the Published one, so the Calibrated cost falls by less (-8.7% against -14.7%). It probably understates fish after the June 2026 jump in titus prices.
- Geography is uneven. The ordinary markets cover only North East, North West, South East and South West states, with no North Central or South South markets. 53 of the 74 series are in Borno, Yobe and Adamawa, which follows where WFP collects prices, not where Nigerians live. The zone rows are single-point series, and there is no North East zone row.
- The basket quantities and the 2,500 kcal target are assumptions, and the basket is fixed, so results do not show how households change what they buy.
- Household members are assumed to eat the same as an adult, and the whole wage is assumed to be spent on this basket. The legal minimum is not what everyone is paid.
- The basket leaves out oil, vegetables, sugar and salt, as well as all non-food costs and cooking fuel, so it is not a nutritionally complete diet.
- October 2026 is the last complete month. November 2026 is provisional.

## Method

1. **Load.** The World Bank Real Time Food Prices file for Nigeria (model-based monthly prices, 74 market, state and zone series, Jan 2007 to Nov 2026) is loaded unchanged, as text, into a raw schema in PostgreSQL. The load is all-or-nothing: a row-count mismatch rolls it back.
2. **Clean.** Prices are quoted per pack, so they are converted to naira per kg (per egg for eggs). The "Market Average" series is identical to the Abia series in all 3,824 item-months, so it is excluded from comparisons. The quality columns are the same for every series and cannot be used to filter or weight.
3. **Basket.** Ten staples. The quantities are the analyst's assumptions, not survey data:

| Item | Per adult per 30 days |
|---|---|
| Rice (imported) | 5 kg |
| Beans (cowpea) | 3 kg |
| Gari (white) | 5 kg |
| Yam | 5 kg |
| Maize (white) | 3 kg |
| Groundnuts (unshelled) | 1 kg |
| Fish (tilapia, catfish, mackerel as a proxy for titus) | 1.5 kg |
| Beef | 1 kg |
| Onions | 1.5 kg |
| Eggs | 15 (55 g each) |

4. **Energy.** Energy and protein come from the FAO/INFOODS West African Food Composition Table (WAFCT 2019). The base basket gives 2,343.7 kcal and 69.9 g protein per adult per day. Costs are scaled to a target of 2,500 kcal per day (a low case of 2,000 and a high case of 3,000 can be selected).
5. **Two price series.** Published uses the World Bank prices as given and is the lower bound. Calibrated multiplies each World Bank item series by (NBS May 2026 price / World Bank May 2026 price), which keeps the World Bank trend and fixes the level. Yam and groundnuts have no usable NBS price and keep a factor of 1.
6. **Days of basket.** Days = wage / (30-day basket cost x household size) x 30. A state's figure is the average of its markets.
7. **Model and report.** SQL builds staging tables, marts and five views. Power BI reads the views, and its measures are documented in docs/dax_measures.md.

## Repository structure

```text
data/raw/       raw source files (not in the repo)
docs/           business questions, data source, data notes, method and limitations, DAX measures
pipeline/       load_raw.py (loads the World Bank file into PostgreSQL), wafct_explore.py, load log
powerbi/        the Power BI file (local only, not published)
reports/        report PDF exported from Power BI
sql/            12 numbered SQL files (below)
visuals/        page images of the report
```

| SQL file | What it does |
|---|---|
| `01_profile.sql` | Profiles the shape of the raw data |
| `02_reference.sql` | Pack sizes and quality figures from the World Bank ticker information file |
| `03_prices_long.sql` | One row per market, month and item, with price per kg (per egg for eggs) |
| `04_nutrition_ref.sql` | Energy and protein per 100 g edible portion, from WAFCT 2019 |
| `05_basket_ref.sql` | Basket quantities per adult per 30 days |
| `06_basket_cost.sql` | Basket cost for one month at National Average prices (change the date in the query) |
| `07_nbs_scenario.sql` | NBS May 2026 national average prices |
| `08_marts.sql` | Marts: geography, date and item-level basket cost |
| `09_calibration.sql` | Calibration factors (NBS / World Bank, May 2026) |
| `10_analysis.sql` | Days of basket by wage and household size, and the wage needed for 30 days |
| `11_powerbi_views.sql` | The five views Power BI reads |
| `12_wage_regimes.sql` | Legal minimum wage in force by month |

## How to reproduce

You need PostgreSQL (built with 18), Python (built with 3.14.3) and, to rebuild the report, Power BI Desktop on Windows.

1. Clone the repository and create the Python environment:

   ```powershell
   git clone https://github.com/tolu31/nigeria-food-affordability.git
   cd nigeria-food-affordability
   python -m venv .venv
   .venv\Scripts\Activate.ps1
   pip install -r requirements.txt
   ```

2. Create an empty PostgreSQL database called `food_affordability`. Copy `.env.example` to `.env` and put your password in `PGPASSWORD`. The `.env` file is git-ignored and must stay private.
3. Download the World Bank Nigeria Real Time Food Prices file from the catalogue link in `docs/data_source.md` (read its terms of use first). Put `NGA_RTFP_mkt_2007_2026-11-02.csv` in `data/raw/`. The loader expects exactly one `NGA_RTFP_mkt*.csv` there.
4. Load the raw data: `python pipeline\load_raw.py`
5. Connect to `food_affordability` in pgAdmin and run the files in `sql/` in numeric order. Files 01, 06 and 10 are analysis queries. The others build tables, views and marts. Each file's header says what it needs: 04 before 05, 08 after 02 to 05, 09 after 08 (rerun 09 after any rerun of 08) and 11 after 08 and 09.
6. The `.pbix` file is not published. To rebuild the report, connect Power BI Desktop to the database, load the five views from file 11 and the wage regime table from file 12, add the small slicer tables (KcalTarget, PriceSeries, WageScenario, HouseholdScenario) and recreate the measures from `docs/dax_measures.md`.

The NBS, WFP and WAFCT values used in the project are typed into the SQL files, so those source files are not needed to rerun the pipeline.

## Sources and terms

| Source | Used for | Link |
|---|---|---|
| World Bank Microdata Library, Real Time Food Prices, Nigeria (catalogue 4503), file version 2026-11-02, accessed 17 Nov 2026 | Modelled monthly prices by market, state and zone (the Published series) | https://microdata.worldbank.org/index.php/catalog/4503 |
| National Bureau of Statistics (NBS), Selected Food Price Watch, May 2026 | National average prices used to calibrate the World Bank series (the Calibrated series) | https://www.nigerianstat.gov.ng |
| FAO/INFOODS Food Composition Table for Western Africa (WAFCT 2019) | Energy and protein per 100 g edible portion | https://openknowledge.fao.org/handle/20.500.14283/ca7779b |
| World Food Programme (WFP) food prices for Nigeria, via the Humanitarian Data Exchange | Cross-checks and market geography only | https://data.humdata.org/organization/wfp?vocab_Topics=prices |
| Maduako and Hamman (2004), Nigerian Journal of Technology 24(2): 12-18 | Groundnut edible portion | |
| Lagos State price tracker and a one-day shop check, Nov 2026 | Spot checks only | |

Citations:

- Andree, B. P. J. (2021). Monthly food price estimates by product and market (Version 2026-11-02). NGA_2021_RTFP_v02_M. Washington, DC: World Bank Microdata Library. https://doi.org/10.48529/2ZH0-JF55
- Vincent, A., Grande, F., Compaore, E., et al. (2020). FAO/INFOODS Food Composition Table for Western Africa (2019): User Guide and Condensed Food Composition Table. Rome: FAO.

Terms:

- World Bank data: the catalogue page states that the estimates are built from public data and that the dataset is published as open data, provided without warranty, and it asks users to cite the dataset as above. The Microdata Library terms also say not to imply World Bank endorsement and not to use its logo. Terms: https://microdata.worldbank.org/terms-of-use
- WFP food prices are published on the Humanitarian Data Exchange under Creative Commons Attribution for Intergovernmental Organisations (CC BY-IGO). Source: World Food Programme (WFP), via the Humanitarian Data Exchange.
- NBS and FAO/INFOODS: each publisher sets its own terms of use. Read them before reusing their data.
- The World Bank updates this dataset about weekly, so a download made later can give slightly different numbers from those shown here. This project used the 2026-11-02 file.
- The raw source files are not in this repository. Download them from the publishers.
- This project is independent. It is not endorsed by the World Bank, NBS, WFP or FAO and uses none of their logos. The figures here are the author's own calculations from modelled and published prices, not official statistics.
