# Data

`Data.Gov_-_FY25_Q4.csv` is published by the Export-Import Bank of the United States (EXIM).

| | |
|---|---|
| Source | [EXIM on Data.gov](https://catalog.data.gov/organization/exim) |
| Direct file | [Data.Gov - FY25 Q4.csv](https://img.exim.gov/s3fs-public/dataset/vbhv-d8am/Data.Gov+-+FY25+Q4.csv) |
| Official column guide | [Data dictionary (PDF)](https://img.exim.gov/s3fs-public/dataset/vbhv-d8am/EXIM_Data.gov_Report_Data_Dictionary.pdf) |
| Period | 1 October 2006 to 30 September 2025 (FY2007 to FY2025) |
| Size | 52,122 rows, 33 named columns and one unnamed marker column |
| Access | Public. Data.gov lists no separate licence for it |

## Points to know before using it

- A US fiscal year runs from October to September, so FY2025 ended on 30 September 2025.
- `Unique Identifier` has no repeats. One `Deal Number` can cover several rows.
- Dates come in mixed formats such as `11/29/2006`, `03-09-2007` and `03-09-07`.
- `Country` means where the credit risk sits, not always where the goods went. This is why the United States appears with $34.7bn.
- `Multiple - Countries` covers 33,526 rows, mostly insurance policies that span many buyers.
- Only 6 rows are declined, so the file cannot support an approval-rate study.
- 850 approved deals were later cancelled. They stay in the totals and add up to $5.41bn.
- Small business, woman owned and minority owned amounts overlap. 4,808 of the 5,050 rows with a woman owned amount also have a small business amount.
