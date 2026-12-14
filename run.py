import pandas as pd
import sqlite3

# Load CSV
df = pd.read_csv(
    r"F:\supermart-sql-analytics\supermart-sql-analytics\Supermart Grocery Sales - Retail Analytics Dataset (3).csv"
)

# Create database
conn = sqlite3.connect("orders.db")

# Create table named orders
df.to_sql("orders", conn, if_exists="replace", index=False)

print("Table created successfully")