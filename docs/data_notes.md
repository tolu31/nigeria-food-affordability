# Data notes

| # | Note | Decision |
|---|------|----------|
| 1 | Prices are model-based estimates. The documentation lists a data coverage of 6.77% to 28.76% per item and an imputation model (two-stage cubist). | State this clearly in the README and treat results as estimates. |
| 2 | Prices are quoted per pack (for example beans 2.5 kg, rice 2.8 kg, eggs 30 pieces, milk 400 g). | Convert to price per kg (per piece for eggs) before any comparison or basket. |
| 3 | The file has 74 location series, 239 months each (Jan 2007 to Nov 2026). Some are aggregates (National Average, Market Average, a Kano State row, geopolitical zones). 53 ordinary markets are in Borno, Yobe and Adamawa. | Do not average all series into a national figure. Use the aggregate series or weight by state, after checking how they are built. |
| 4 | Nov 2026 is the current month and provisional. | Last complete month is Oct 2026. |
| 5 | rice and rice_fao are both imported rice. | Use one rice series in the basket. |
| 6 | The c_ column (close) is used as the monthly price. For rice since 2025 the open, high, low and close averages are within a few percent of each other, and no row has a high below its low. Using the mean of all four would raise rice by about 1.6%. | Keep c_ and record it as an assumption. |
| 7 | The quality columns (data_coverage, data_coverage_recent, index_confidence_score, spatially_interpolated) were constant across months for the market checked. | They describe a series, not individual months. Check variation across markets before using them. |
| 8 | Oct 2026 national averages for gari, maize, sorghum and millet may be low for what buyers pay. | Validate a few price levels against NBS published prices and note it as a limitation. |

## Validation notes
- Quality columns (data_coverage = 15.15, spatially_interpolated = 0) are identical for all 74 series, so they cannot be used to filter or weight markets.
- The ordinary markets cover only North East, North West, South East and South West states. There are no North Central or South South markets, and no North East zone row.
- Spot check, one Lagos shop, one day: garri N1,500 per 2.6 kg paint = N577/kg (dataset Lagos Oct 2026: N562); white maize N2,000 per 3.5 kg = N571/kg (dataset: N578); yellow maize N2,500 per 3.5 kg = N714/kg. This is one observation, not a survey.
- Still to do: compare a few price levels with NBS published prices.

- Aggregate rows (Oct 2026): the five zone rows are single-point series. The National Average is not a weighted mean of them (its beans value, N816/kg, is below all five zone rows, N819 to N995), so how it is built is still to be confirmed.
- The zone rows differ from real markets in the same area by about 4 to 12% (South West row vs Lagos market). Kano State (1) and the Kano (Dawanau) market differ by about 16% on rice. These are model estimates with this much spread.

## Decision: representing Nigeria
- Headline national figure: the National Average row, labelled "modelled national average published in the World Bank dataset (construction not fully documented in the files we hold)".
- Sensitivity check: the mean of the five zone rows, shown beside it (about 5 to 8% different on most items).
- Zone comparison: the five zone rows (there is no North East zone row). State and market drill-downs: the real market series.
- A plain average across all markets is not used, because 53 of 74 series are in Borno, Yobe and Adamawa.
- Why the North East dominates: the World Bank file's ordinary markets are in the same 14 states as the WFP market network (117 markets, 75 of them in Borno, Yobe and Adamawa, 64%). The skew comes from where WFP collects prices, not from where Nigerians live. The WFP markets list holds no prices, so it was used for geography only.

## Price source cross-check (May 2026)
- NBS Selected Food Price Watch, May 2026, national averages per kg: garri white N813, white maize N816, onions N1,180, brown beans N1,345, local short-grain rice N1,905, imported long-grain rice N2,246, boneless beef N7,171. NBS reports state averages and takes the national figure as the average of the states.
- World Bank values for the same month (national row, N per kg): garri 726, maize 719, onions 797, beans 819, rice 1,710 (rice_fao 2,107), beef 5,562. The World Bank is lower on every item, by about 11% to 39%.
- Fish: World Bank fish (about N961/kg) is far below NBS fish (N5,900 to N7,400). It is probably a different product. Not yet confirmed.
- Yam: NBS labels yam tuber as 1 kg at N2,347, which looks like a per-tuber price. Not used for comparison.
- Eggs: World Bank N219 per egg; NBS N205 (crate of 30 divided by 30) or N261 (single egg).
- Proposed approach: show results at World Bank prices and at NBS May 2026 prices side by side, as a range. Neither source is treated as the truth.
- WFP observed prices stop in January 2023 for Lagos, Kano and most states. For that month the World Bank values match WFP within about 3%, except Kano maize (+14%). WFP is an input to the World Bank model, so this is not an independent test.

## Update 14 Dec 2026
- The World Bank labels the beans series "Beans (red)". The basket uses the WAFCT cowpea entry (cowpea assumed), so the beans figures are an approximation.
- The World Bank dataset is live and updated about weekly. This project uses the 2026-11-02 file (accessed 2026-11-17), so a later download can differ slightly.
- Published and Calibrated change differently from Jul 2024 to Oct 2026 (-14.7% and -8.7%) because Calibrated multiplies each item by its own fixed factor. Fish (factor 6.85) rose about 51% and weighs far more in the Calibrated basket.
- State figures are averages of a state's markets: Borno 28, Yobe 18, Adamawa 7, Kaduna, Kano and Katsina 2 each, every other state 1.
- The six-state-free ordinary markets cover only North East, North West, South East and South West states. There are no North Central or South South markets.
