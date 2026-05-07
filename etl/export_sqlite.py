"""
etl/export_sqlite.py
Convert COID CSV exports to a portable SQLite database.

Usage:
    python etl/export_sqlite.py

Prerequisites:
    pip install pandas

Input:  data/*.csv  (exported from PostgreSQL via \copy)
Output: data/coid.db
"""

import sqlite3
import pandas as pd
from pathlib import Path

DATA_DIR = Path(__file__).parent.parent / "data"
DB_PATH  = DATA_DIR / "coid.db"

# Load order respects foreign key dependencies
TABLES = [
    "country",
    "type",
    "category",
    "incident",
    "incident_target",
]

def main():
    if DB_PATH.exists():
        DB_PATH.unlink()
        print(f"Removed existing {DB_PATH.name}")

    conn = sqlite3.connect(DB_PATH)

    for table in TABLES:
        csv_path = DATA_DIR / f"{table}.csv"
        if not csv_path.exists():
            print(f"  SKIP  {table}.csv not found — run CSV exports first")
            continue

        df = pd.read_csv(csv_path)
        df.to_sql(table, conn, if_exists="replace", index=False)
        print(f"  OK    {table:<20} {len(df):>6} rows")

    conn.close()
    size_kb = DB_PATH.stat().st_size / 1024
    print(f"\nCreated: {DB_PATH}  ({size_kb:.1f} KB)")
    print("Open with: DB Browser for SQLite  https://sqlitebrowser.org/")


if __name__ == "__main__":
    main()
