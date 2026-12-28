from pathlib import Path

import pandas as pd

DATA = Path(__file__).resolve().parents[1] / "data" / "Data.Gov_-_FY25_Q4.csv"
APPROVED = "Approved/Declined Amount"
DISBURSED = "Disbursed/Shipped Amount"
UNDISBURSED = "Undisbursed Exposure Amount"
OUTSTANDING = "Outstanding Exposure Amount"
SMALL = "Small Business Authorized Amount"
WOMAN = "Woman Owned Authorized Amount"
MINORITY = "Minority Owned Authorized Amount"
GEOGRAPHY = [
    "Country",
    "Primary Exporter City",
    "Primary Exporter State Code",
    "Primary Exporter State Name",
]
PROGRAM = ["Program", "Policy Type", "Decision Authority", "Term"]


def load():
    deals = pd.read_csv(DATA, encoding="utf-8-sig", dtype=str, keep_default_na=False)
    deals.columns = deals.columns.str.strip()
    for column in [APPROVED, DISBURSED, UNDISBURSED, OUTSTANDING, SMALL, WOMAN, MINORITY]:
        deals[column] = pd.to_numeric(deals[column])
    category = pd.Series("Standard", index=deals.index)
    category[deals[SMALL] > 0] = "Small Business"
    category[deals[MINORITY] > 0] = "Minority Owned"
    category[deals[WOMAN] > 0] = "Woman Owned"
    deals["Diversity Category"] = category
    return deals


def build_checks(deals):
    approved = deals[deals["Decision"] == "Approved"]
    total = approved[APPROVED].sum()
    by_year = approved.groupby("Fiscal Year")[APPROVED].sum()
    growth = by_year.pct_change() * 100
    by_country = approved.groupby("Country")[APPROVED].sum() / 1e9
    exposure = deals.groupby("Program")[OUTSTANDING].sum() / 1e9
    program_share = deals["Program"].value_counts(normalize=True) * 100
    category_share = deals["Diversity Category"].value_counts(normalize=True) * 100
    by_state = deals.groupby("Primary Exporter State Name")[WOMAN].sum() / 1e9
    diversity = deals[[SMALL, WOMAN, MINORITY]]
    business = ["Brokered", "Deal Cancelled", "Diversity Category"]
    return [
        ("Transactions", len(deals), 52122, 0),
        ("Dim_Geography rows", len(deals[GEOGRAPHY].drop_duplicates()), 7244, 0),
        ("Dim_Program rows", len(deals[PROGRAM].drop_duplicates()), 52, 0),
        ("Dim_BusinessType rows", len(deals[business].drop_duplicates()), 16, 0),
        ("Total approved, $bn", total / 1e9, 263.48, 2),
        ("Total disbursed, $bn", deals[DISBURSED].sum() / 1e9, 223.03, 2),
        ("Outstanding exposure, $bn", deals[OUTSTANDING].sum() / 1e9, 17.63, 2),
        ("Disbursement rate", deals[DISBURSED].sum() / total, 0.85, 2),
        ("Undisbursed ratio", deals[UNDISBURSED].sum() / total, 0.06, 2),
        ("Average deal size, $M", total / len(approved) / 1e6, 5.06, 2),
        ("Small business, $bn", deals[SMALL].sum() / 1e9, 61.37, 2),
        ("Minority owned, $bn", deals[MINORITY].sum() / 1e9, 7.06, 2),
        ("Woman owned, $bn", deals[WOMAN].sum() / 1e9, 4.34, 2),
        ("Combined diversity ratio", diversity.sum().sum() / total, 0.28, 2),
        ("FY2019 growth, %", growth["2019"], 147.18, 2),
        ("FY2016 growth, %", growth["2016"], -59.32, 2),
        ("Mexico approved, $bn", by_country["Mexico"], 17.6, 1),
        ("India approved, $bn", by_country["India"], 10.4, 1),
        ("Guarantee exposure, $bn", exposure["Guarantee"], 9.46, 2),
        ("Loan exposure, $bn", exposure["Loan"], 6.34, 2),
        ("Insurance share of deals, %", program_share["Insurance"], 81.78, 2),
        ("Small business share of deals, %", category_share["Small Business"], 65.59, 2),
        ("California woman owned, $bn", by_state["California"], 0.62, 2),
    ]


def main():
    failed = 0
    checks = build_checks(load())
    print(f"{'Check':<36}{'From CSV':>12}{'Dashboard':>12}  Result")
    for name, value, shown, digits in checks:
        matches = round(float(value), digits) == shown
        failed += not matches
        result = "match" if matches else "DIFFERENT"
        print(f"{name:<36}{value:>12,.{digits}f}{shown:>12,.{digits}f}  {result}")
    print(f"\n{len(checks) - failed} of {len(checks)} match")
    raise SystemExit(1 if failed else 0)


if __name__ == "__main__":
    main()
