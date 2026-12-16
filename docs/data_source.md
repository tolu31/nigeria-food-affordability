# Data source
- Dataset: Nigeria Real Time Food Prices (RTFP), monthly, by market
- Publisher: World Bank Microdata Library
- URL: https://microdata.worldbank.org/index.php/catalog/4503
- Version: 2026-11-02
- File name: NGA_RTFP_mkt_2007_2026-11-02.zip
- Terms of use: https://microdata.worldbank.org/terms-of-use
- Accessed: 2026-11-17
- Note: prices are model-based estimates built from WFP, FAO and national statistics price data, with missing values imputed.

## Other sources

### NBS Selected Food Price Watch, May 2026
- Publisher: National Bureau of Statistics (Nigeria)
- Files: Selected_Food_Report_May 26.zip (an Excel table and a PDF report), kept in data/raw/nbs/
- Used for: national average prices for the Calibrated series (NBS May 2026 price / World Bank May 2026 price, per item)
- Accessed: November 2026
- Notes: NBS takes the national figure as the average of the states. Yam is labelled per kg but looks like a per-tuber price, so it is not used. Check the NBS website for its terms of use.

### FAO/INFOODS Food Composition Table for Western Africa (WAFCT 2019)
- Publisher: FAO/INFOODS. File: WAFCT_2019.xlsx, kept in data/raw/wafct/
- Used for: energy (kcal) and protein per 100 g edible portion for the ten basket items (sheet "03 NV_sum_39 (per 100g EP)")
- Accessed: November 2026
- Citation: Vincent, A., Grande, F., Compaore, E., et al. (2020). FAO/INFOODS Food Composition Table for Western Africa (2019): User Guide and Condensed Food Composition Table. Rome: FAO.
- Notes: check the licence on the FAO publication page before reusing the table.

### WFP food prices for Nigeria (Humanitarian Data Exchange)
- File: wfp_food_prices_nga.csv (91,215 rows, 68 markets in 14 states), kept in data/raw/wfp/
- Used for: a cross-check of World Bank values for Jan 2023, and market geography. WFP is an input to the World Bank model, so this is not an independent test.
- Licence: shown on the HDX dataset page as Creative Commons Attribution for Intergovernmental Organisations (CC BY-IGO).
- Accessed: November 2026

### Lagos State price tracker and a shop check
- File: lagosagric_price_tracker.xlsx (November 2026 weekly sheet) and one Lagos shop, one day.
- Used for: spot checks only. Not used in any calculation.
