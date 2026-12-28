# Data model

The raw file is one flat table. Power Query splits it into one fact table and four dimensions.

![Star schema](star_schema.svg)

## Tables

| Table | Rows | One row is |
|---|---:|---|
| `Fact_Deals` | 52,122 | One EXIM transaction |
| `Dim_Date` | 8,858 | One day, 1 October 2006 to 31 December 2030 |
| `Dim_Geography` | 7,244 | One combination of country, exporter city and state |
| `Dim_Program` | 52 | One combination of program, policy type, decision authority and term |
| `Dim_BusinessType` | 16 | One combination of brokered, cancelled and diversity category |
| `_Measures` | | Holds the DAX measures only |

## Relationships

| From (many) | To (one) | Key |
|---|---|---|
| `Fact_Deals[Decision Date]` | `Dim_Date[Date]` | Date |
| `Fact_Deals[GeoKey]` | `Dim_Geography[GeoKey]` | Surrogate key |
| `Fact_Deals[ProgramKey]` | `Dim_Program[ProgramKey]` | Surrogate key |
| `Fact_Deals[BusinessKey]` | `Dim_BusinessType[BusinessKey]` | Surrogate key |

All four filter in one direction, from the dimension to the fact table. The source query is also loaded and linked one to one on `Unique Identifier`, filtering both ways.

## Power Query steps

The scripts are in [`powerbi/queries`](../powerbi/queries).

1. `Source` promotes the headers and drops ten columns that the report does not use.
2. It replaces missing cities, states, policy types and decision authorities with clear labels such as `Unknown City`.
3. It adds `Diversity Category`. Woman owned is checked first, then minority owned, then small business. Everything else is standard.
4. Each dimension keeps its own columns, removes duplicates and adds an index as the key.
5. `Fact_Deals` rewrites the mixed date formats, reads them with the `en-US` locale and turns `N/A` dates into blanks.
6. It then merges in the three keys and removes the text columns that now live in the dimensions.

`Dim_Date` is written in M. Its fiscal year starts in October.
