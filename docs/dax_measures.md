# DAX measures (Power BI report)

Tables: Geo, Date (monthly), BasketGeoMonth, ItemCost, Energy, WageRegime. Controls: Wage, Household and KcalTarget (what-if parameters) and PriceSeries. Create each measure in the BasketGeoMonth table (New measure), one at a time.

## Controls (read the slicer values; defaults apply when nothing is selected)

Wage Selected = SELECTEDVALUE(Wage[Wage], 70000)

Household Selected = SELECTEDVALUE(Household[Household], 1)

Kcal Selected = SELECTEDVALUE(KcalTarget[KcalTarget], 2500)

Series Selected = SELECTEDVALUE(PriceSeries[Series], "Published")

## Energy of the base basket (kcal per adult per day)

Base Kcal = MAX(Energy[kcal_per_day])

## Basket cost: average across the places and months in view, so a state with 28 markets is averaged, not added up

Base Cost =
AVERAGEX(
    SUMMARIZE(BasketGeoMonth, BasketGeoMonth[geo_id], BasketGeoMonth[price_date]),
    IF([Series Selected] = "Calibrated",
        CALCULATE(SUM(BasketGeoMonth[base_cost_calibrated])),
        CALCULATE(SUM(BasketGeoMonth[base_cost_published]))
    )
)

## Scaling to the energy target, and to the household

Adult Cost 30 Days = DIVIDE([Base Cost] * [Kcal Selected], [Base Kcal])

Household Cost 30 Days = [Adult Cost 30 Days] * [Household Selected]

## Answers: days of basket the selected wage buys, and the share of the wage the basket takes

Days Covered = DIVIDE([Wage Selected], [Household Cost 30 Days]) * 30

Share Of Wage = DIVIDE([Household Cost 30 Days], [Wage Selected])

## Change since the July 2024 baseline

Cost Jul 2024 = CALCULATE([Adult Cost 30 Days], ALL('Date'), 'Date'[price_date] = DATE(2024, 7, 1))

Change Vs Jul 2024 =
VAR Base2024 = [Cost Jul 2024]
RETURN IF(NOT ISBLANK(Base2024), DIVIDE([Adult Cost 30 Days], Base2024) - 1)

## Legal minimum wage in force in each month (from WageRegime), and the days it bought

Legal Minimum Wage =
VAR d = MAX('Date'[price_date])
RETURN CALCULATE(
    MAX(WageRegime[wage_ngn]),
    FILTER(ALL(WageRegime), WageRegime[start_date] <= d && WageRegime[end_date] >= d)
)

Days Covered Legal Minimum = DIVIDE([Legal Minimum Wage], [Household Cost 30 Days]) * 30

Notes: the Date table is monthly (first of each month), so it is not marked as a date table; axes use price_date. Costs are modelled estimates; see docs/method_and_limitations.md.

## Scenario grid (Scenarios page; WageScenario and HouseholdScenario are small disconnected tables)

Days Grid = DIVIDE(MAX(WageScenario[Wage]), [Adult Cost 30 Days] * MAX(HouseholdScenario[People])) * 30

Wage Needed Grid = [Adult Cost 30 Days] * MAX(HouseholdScenario[People])


## Item measures (Drivers page)

Item Cost Scaled =
VAR raw =
    AVERAGEX(
        SUMMARIZE(ItemCost, ItemCost[geo_id], ItemCost[price_date]),
        IF([Series Selected] = "Calibrated",
           CALCULATE(SUM(ItemCost[cost_calibrated])),
           CALCULATE(SUM(ItemCost[cost_published]))))
RETURN DIVIDE(raw * [Kcal Selected], [Base Kcal])

Item Cost Jul 2024 = CALCULATE([Item Cost Scaled], ALL('Date'), 'Date'[price_date] = DATE(2024, 7, 1))

Item Change Since Jul 2024 = [Item Cost Scaled] - [Item Cost Jul 2024]

Item Share Of Basket = DIVIDE([Item Cost Scaled], CALCULATE([Item Cost Scaled], ALL(ItemCost[item_label])))

Notes: Item Cost Scaled picks the Published or Calibrated cost column from the Series slicer, then scales it by the selected kcal target divided by the base basket kcal. Item Cost Jul 2024 ignores the Date filter, so it stays fixed when the month slicer moves. Item Share Of Basket divides by the total across all items.
