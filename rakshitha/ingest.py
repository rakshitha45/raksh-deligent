import sqlite3
from pathlib import Path

import pandas as pd

DATA_DIR = Path('data')
DB_PATH = Path('ecommerce.db')

TABLE_FILES = {
    'customers': 'customers.csv',
    'products': 'products.csv',
    'orders': 'orders.csv',
    'order_items': 'order_items.csv',
    'payments': 'payments.csv',
}

def load_dataframes():
    dataframes = {}
    for table, filename in TABLE_FILES.items():
        csv_path = DATA_DIR / filename
        if not csv_path.exists():
            raise FileNotFoundError(f"Required CSV not found: {csv_path}")
        dataframes[table] = pd.read_csv(csv_path)
    return dataframes

def ingest():
    dataframes = load_dataframes()
    with sqlite3.connect(DB_PATH) as conn:
        for table, df in dataframes.items():
            df.to_sql(table, conn, if_exists='replace', index=False)

def main():
    ingest()
    print('Data Ingested Successfully')

if __name__ == '__main__':
    main()
