"""Portfolio analysis with pandas. Run from the project folder."""
from pathlib import Path
import pandas as pd

DATA = Path(__file__).with_name("sales_data.csv")
df = pd.read_csv(DATA, parse_dates=["Order_Date"])

kpis = pd.Series({
    "Umsatz": df["Revenue"].sum(),
    "Gewinn": df["Profit"].sum(),
    "Gewinnmarge": df["Profit"].sum() / df["Revenue"].sum(),
    "Bestellungen": df["Order_ID"].nunique(),
    "Durchschnittlicher Bestellwert": df.groupby("Order_ID")["Revenue"].sum().mean(),
})

monthly = df.groupby("Month", as_index=False).agg(Umsatz=("Revenue", "sum"), Gewinn=("Profit", "sum"))
monthly["Marge"] = monthly["Gewinn"] / monthly["Umsatz"]
top_products = df.groupby("Product_Name", as_index=False).agg(Umsatz=("Revenue", "sum"), Gewinn=("Profit", "sum")).sort_values("Umsatz", ascending=False)
regions = df.groupby("Region", as_index=False).agg(Umsatz=("Revenue", "sum"), Gewinn=("Profit", "sum")).sort_values("Umsatz", ascending=False)
regions["Marge"] = regions["Gewinn"] / regions["Umsatz"]

print("\nKPI\n", kpis.round(2))
print("\nTop 5 Produkte\n", top_products.head(5).round(2).to_string(index=False))
print("\nRegionen\n", regions.round(2).to_string(index=False))

monthly.to_csv(DATA.with_name("monthly_summary.csv"), index=False)
top_products.to_csv(DATA.with_name("product_summary.csv"), index=False)
regions.to_csv(DATA.with_name("region_summary.csv"), index=False)
