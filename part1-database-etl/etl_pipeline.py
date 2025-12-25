import pandas as pd
import mysql.connector
import re
from datetime import datetime


conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="password",
    database="fleximart"
)
cursor = conn.cursor()

report = []

def standardize_phone(phone):
    if pd.isna(phone):
        return None
    digits = re.sub(r"\D", "", phone)
    if len(digits) == 10:
        return "+91-" + digits
    return "+91-" + digits[-10:]

def standardize_date(date):
    try:
        return pd.to_datetime(date, dayfirst=True).strftime("%Y-%m-%d")
    except:
        return None

def title_case(val):
    if pd.isna(val):
        return None
    return val.strip().title()


customers = pd.read_csv("data/customers_raw.csv")
before = len(customers)

customers.drop_duplicates(inplace=True)
customers["email"].fillna("unknown_" + customers.index.astype(str) + "@mail.com", inplace=True)
customers["phone"] = customers["phone"].apply(standardize_phone)
customers["registration_date"] = customers["registration_date"].apply(standardize_date)

after = len(customers)
report.append(f"Customers: {before} processed, {before-after} duplicates removed")

for _, row in customers.iterrows():
    cursor.execute("""
        INSERT IGNORE INTO customers (first_name, last_name, email, phone, city, registration_date)
        VALUES (%s,%s,%s,%s,%s,%s)
    """, tuple(row[1:]))


products = pd.read_csv("data/products_raw.csv")
before = len(products)

products.drop_duplicates(inplace=True)
products["category"] = products["category"].apply(title_case)
products["price"].fillna(products["price"].median(), inplace=True)
products["stock_quantity"].fillna(0, inplace=True)

after = len(products)
report.append(f"Products: {before} processed, {before-after} duplicates removed")

for _, row in products.iterrows():
    cursor.execute("""
        INSERT INTO products (product_name, category, price, stock_quantity)
        VALUES (%s,%s,%s,%s)
    """, tuple(row[1:]))


sales = pd.read_csv("data/sales_raw.csv")
before = len(sales)

sales.drop_duplicates(inplace=True)
sales["order_date"] = sales["order_date"].apply(standardize_date)

after = len(sales)
report.append(f"Sales: {before} processed, {before-after} duplicates removed")

for _, row in sales.iterrows():
    if pd.isna(row["customer_id"]) or pd.isna(row["product_id"]):
        continue

    cursor.execute("""
        INSERT INTO orders (customer_id, order_date, total_amount, status)
        VALUES (%s,%s,%s,'Completed')
    """, (row["customer_id"], row["order_date"], row["total_amount"]))

    order_id = cursor.lastrowid

    cursor.execute("""
        INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal)
        VALUES (%s,%s,%s,%s,%s)
    """, (
        order_id,
        row["product_id"],
        row["quantity"],
        row["unit_price"],
        row["quantity"] * row["unit_price"]
    ))

conn.commit()


with open("part1-database-etl/data_quality_report.txt", "w") as f:
    for line in report:
        f.write(line + "\n")

print("ETL Completed Successfully")
