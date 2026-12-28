<p align="center">
  <img src="docs/banner.svg" alt="US EXIM Bank in Power BI: $263 billion of export deals, one star schema" width="100%">
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Power%20BI-F2C811?style=for-the-badge&logoColor=black" alt="Power BI">
  <img src="https://img.shields.io/badge/Power%20Query-217346?style=for-the-badge" alt="Power Query">
  <img src="https://img.shields.io/badge/DAX-1F6FEB?style=for-the-badge" alt="DAX">
  <img src="https://img.shields.io/badge/Star%20schema-30363D?style=for-the-badge" alt="Star schema">
</p>

<p align="center">
  <b>An interactive Power BI report on 52,122 export finance deals from FY2007 to FY2025, with $263.48bn approved by the US Export-Import Bank.</b><br>
  Course project for INT387 Data Analysis and Visualization, April 2026.
</p>

<p align="center">
  <a href="https://app.powerbi.com/view?r=eyJrIjoiYjA5OTJjYWItMTdkNC00NzY3LThlNjItYTMxYzFjMzdiNGI5IiwidCI6ImUxNGU3M2ViLTUyNTEtNDM4OC04ZDY3LThmOWYyZTJkNWE0NiIsImMiOjEwfQ%3D%3D"><img src="https://img.shields.io/badge/Open%20the%20live%20report-58A6FF?style=for-the-badge" alt="Open the live report"></a>
</p>

<p align="center">
  <a href="#-key-findings">Findings</a> ·
  <a href="#-report-pages">Pages</a> ·
  <a href="#-data-model">Data model</a> ·
  <a href="#-open-the-report">Open the report</a>
</p>

<p align="center">
  <img src="docs/stats.svg" alt="$263.48bn approved, 52,122 transactions, four dimension tables and one fact table, 27 DAX measures, 4 report pages, 23 of 23 numbers match the raw CSV" width="100%">
</p>

<p align="center">
  <a href="https://app.powerbi.com/view?r=eyJrIjoiYjA5OTJjYWItMTdkNC00NzY3LThlNjItYTMxYzFjMzdiNGI5IiwidCI6ImUxNGU3M2ViLTUyNTEtNDM4OC04ZDY3LThmOWYyZTJkNWE0NiIsImMiOjEwfQ%3D%3D"><img src="docs/screenshots/executive_overview.jpg" alt="Executive overview page with five KPI cards, approved amount by year, top 10 countries and deal count by program" width="100%"></a><br>
  <sub>The executive overview. Click it to open the live report.</sub>
</p>

## 💡 Key findings

- **Approvals peaked at $35.8bn in FY2012 and fell to $3.3bn in FY2018.** The bank's board had no quorum from July 2015 to May 2019, so it [could not approve deals above $10 million](https://www.exim.gov/news/senate-confirms-three-members-for-exim-board-directors-restoring-full-financing-capacity).
- **FY2019 rose 147% after the quorum returned.** Approvals have still not come back to earlier levels: FY2025 closed at $8.7bn.
- **Insurance is 82% of deals but 28% of the money.** Guarantees are 6% of deals and 45% of the money.
- **Guarantees and loans hold 90% of the $17.63bn still outstanding.**
- **Small businesses received $61.37bn, or 23% of approvals.** Their share looks highest in FY2016 to FY2018, mainly because large deals had stopped.

## 📊 Report pages

| Page | What it answers |
|---|---|
| Executive overview | How much was approved, when, where and through which program? |
| Financial exposure | How much was paid out, what is still outstanding, and how did approvals grow? |
| Business demographics | How much support reached small, woman owned and minority owned businesses? |
| Country deep dive | What does one country's portfolio look like? Opens by drill-through |

Year, program, decision and diversity slicers sit on the three main pages. Buttons move between them.

<table>
  <tr>
    <td width="50%"><img src="docs/screenshots/financial_exposure.jpg" alt="Financial exposure page"></td>
    <td width="50%"><img src="docs/screenshots/business_demographics.jpg" alt="Business demographics page"></td>
  </tr>
  <tr>
    <td align="center"><sub>Financial exposure</sub></td>
    <td align="center"><sub>Business demographics</sub></td>
  </tr>
  <tr>
    <td colspan="2"><img src="docs/screenshots/country_deep_dive.jpg" alt="Country deep dive page with city and state maps"></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><sub>Country deep dive, shown here before a country is selected</sub></td>
  </tr>
</table>

## 🧩 Data model

The source is a single flat file. Power Query cleans it and splits it into a star schema.

<p align="center">
  <img src="docs/star_schema.svg" alt="Star schema with Fact_Deals in the centre and Dim_Date, Dim_Geography, Dim_Program and Dim_BusinessType around it" width="100%">
</p>

- **Mixed date formats** are parsed with a fixed US locale, so `03-09-2007` is always 9 March.
- **A custom date table** follows the US fiscal year, which starts in October.
- **A diversity category** is worked out for each deal from its authorized amounts.

More detail: [data model](docs/data_model.md), [what each measure does](docs/measures.md) and [notes on the data](data/README.md).

## 🔍 Checked against the source

[`check_numbers.py`](scripts/check_numbers.py) recalculates 23 dashboard numbers from the raw CSV without using Power BI. All 23 match. The fact table inside the Power BI file was also compared with the CSV, and all amounts and dates agree on all 52,122 rows.

```bash
pip install -r scripts/requirements.txt
python scripts/check_numbers.py
```

> [!NOTE]
> The combined diversity ratio of 0.28 adds three amounts that overlap, so some deals count more than once. Counting each deal once, at its largest category amount, gives 0.24.

## 🚀 Open the report

Open the [live report](https://app.powerbi.com/view?r=eyJrIjoiYjA5OTJjYWItMTdkNC00NzY3LThlNjItYTMxYzFjMzdiNGI5IiwidCI6ImUxNGU3M2ViLTUyNTEtNDM4OC04ZDY3LThmOWYyZTJkNWE0NiIsImMiOjEwfQ%3D%3D). It needs no sign-in or install, and the slicers and page buttons are interactive.

To explore the model, download [`EXIM_Bank_Dashboard.pbix`](powerbi/EXIM_Bank_Dashboard.pbix) and open it in Power BI Desktop on Windows. The data is already inside.

A refresh needs one extra step: in **Transform data > Data source settings**, point the source to `data/Data.Gov_-_FY25_Q4.csv` on your computer.

The code can be read here without Power BI: [27 DAX measures](powerbi/measures.dax) and [6 Power Query scripts](powerbi/queries).

## 📌 Limits

- **Approval rate says little.** The file has only 6 declined deals, so the rate is always close to 100%.
- **Country means credit risk location.** That is why "Multiple - Countries" and "United States" lead the country chart.
- **The FY2026 bar of -100% is not a real fall.** The data ends in FY2025 while the date table runs to 2030.
- **Amounts are not adjusted for inflation.**

## 📁 Repository

```text
powerbi/    Power BI file, DAX measures and Power Query scripts
data/       Source CSV and notes about it
docs/       Data model, measures, diagrams and screenshots
scripts/    Independent check of the dashboard numbers
```

**Author:** Shashank Shekhar Behera

**Data:** [Export-Import Bank of the United States](https://catalog.data.gov/organization/exim). This is a student project and is not affiliated with EXIM.
