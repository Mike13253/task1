import re
import json
import mysql.connector

RAW_FILE = "task1_d.json"

with open(RAW_FILE, "r", encoding="utf-8") as f:
    raw = f.read()

raw = raw.replace("=>", ":")

#print(raw)
raw = re.sub(r':(\w+)\s*:', r'"\1":', raw)     #:id: 123
#print(raw)
data = json.loads(raw)

#print(f"Loaded {len(data)} books.")

conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="root",
    database="bookdb"
)
cur = conn.cursor()

sql = """
    INSERT INTO books (id, title, author, genre, publisher, year, price_raw)
    VALUES (%s, %s, %s, %s, %s, %s, %s)
"""

for b in data:
    cur.execute(sql, (
        b.get("id"),
        b.get("title"),
        b.get("author"),
        b.get("genre"),
        b.get("publisher"),
        b.get("year"),
        b.get("price")
    ))

conn.commit()
cur.close()
conn.close()
