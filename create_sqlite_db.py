import pandas as pd
import sqlite3

# Load CSV into DataFrame
csv_file = 'Online_Retail.csv'
df = pd.read_csv(csv_file, encoding='ISO-8859-1')

# Create SQLite DB and write DataFrame to table
sqlite_db = 'online_retail.db'
conn = sqlite3.connect(sqlite_db)
df.to_sql('online_retail', conn, if_exists='replace', index=False)
conn.close()

print(f"Database '{sqlite_db}' created with table 'online_retail'.")
