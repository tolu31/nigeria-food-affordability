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
