# DAX measures

The model has 27 measures in the `_Measures` table. This page explains them. The full code is in [`measures.dax`](../powerbi/measures.dax).

## Amounts and counts

| Measure | Logic |
|---|---|
| Total Approved Amount | `CALCULATE(SUM(Fact_Deals[Approved/Declined Amount]), Fact_Deals[Decision] = "Approved")` |
| Total Declined Amount | Same, with `"Declined"` |
| Total Disbursed Amount | `SUM(Fact_Deals[Disbursed/Shipped Amount])` |
| Total Undisbursed Exposure | `SUM(Fact_Deals[Undisbursed Exposure Amount])` |
| Total Outstanding Exposure | `SUM(Fact_Deals[Outstanding Exposure Amount])` |
| Deal Count | `COUNTROWS(Fact_Deals)` |
| Approved Deal Count | `CALCULATE(COUNTROWS(Fact_Deals), Fact_Deals[Decision] = "Approved")` |
| Avg Deal Size | Total approved ÷ approved deal count |
| Small Business Amount | Sum of small business authorized amount |
| Woman Owned Amount | Sum of woman owned authorized amount |
| Minority Owned Amount | Sum of minority owned authorized amount |

## Rates

| Measure | Logic |
|---|---|
| Disbursement Rate | Total disbursed ÷ total approved |
| Undisbursed Ratio | Total undisbursed ÷ total approved |
| Exposure Utilization Rate | Total outstanding ÷ total approved |
| Approval Rate | Approved deal count ÷ deal count |
| Woman Owned Ratio | Woman owned ÷ total approved |
| Minority Owned Ratio | Minority owned ÷ total approved |
| Combined Diversity Ratio | (Small + minority + woman owned) ÷ total approved |

## Time intelligence

| Measure | Logic |
|---|---|
| PY Approved Amount | `CALCULATE([Total Approved Amount], SAMEPERIODLASTYEAR(Dim_Date[Date]))` |
| PY Disbursed Amount | Same, for disbursed amount |
| YoY Growth Amount | This year minus last year |
| YoY Growth % | `DIVIDE([YoY Growth Amount], [PY Approved Amount])` |
| YoY Disbursed Growth % | Same, for disbursed amount |
| Running Total Approved FY | `CALCULATE([Total Approved Amount], DATESYTD(Dim_Date[Date], "9/30"))` |
| Deal Count Rolling 12M | `CALCULATE([Deal Count], DATESINPERIOD(Dim_Date[Date], LASTDATE(Dim_Date[Date]), -12, MONTH))` |

## Status flags

| Measure | Value |
|---|---|
| YoY Growth Status | 1 for growth of 5% or more, 0 for 0% to 5%, -1 for a fall |
| Approval Rate Status | 1 for 85% or more, 0 for 70% to 85%, -1 below 70% |
