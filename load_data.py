"""Load Supermart Grocery Sales CSV into SQLite with date cleaning.
The source file mixes two date formats (DD-MM-YYYY and M/D/YYYY),
so dates are parsed conditionally before the loading.
"""
import sqlite3
import pandas as pd

def parse_date(s):
    s = s.strip()
    if "/" in s:
        return pd.to_datetime(s, format="%m/%d/%Y")
    return pd.to_datetime(s, format="%d-%m-%Y")

df = pd.read_csv("F:\supermart-sql-analytics\supermart-sql-analytics\Supermart Grocery Sales - Retail Analytics Dataset (3).csv")
df["Order Date"] = df["Order Date"].apply(parse_date)
df["profit_margin"] = df["Profit"] / df["Sales"]
df.columns = [c.lower().replace(" ", "_") for c in df.columns]


con = sqlite3.connect("orders.db")
df.to_sql("orders", con, if_exists="replace", index=False)
print(f"Loaded {len(df)} rows into orders.db")
