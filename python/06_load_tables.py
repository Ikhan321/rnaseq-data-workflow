"""Load the prepared CSV files from seeds/ into PostgreSQL.

Connection details come from PGHOST, PGUSER, PGPASSWORD, PGDATABASE and PGPORT.
Run from the python/ folder:  python 06_load_tables.py
"""
import os
from pathlib import Path

import pandas as pd
from sqlalchemy import URL, create_engine, text

url = URL.create(
    "postgresql+psycopg2",
    username=os.environ["PGUSER"],
    password=os.environ["PGPASSWORD"],
    host=os.environ["PGHOST"],
    port=int(os.environ.get("PGPORT", "5432")),
    database=os.environ["PGDATABASE"],
)
schema = os.environ.get("DBT_SCHEMA", "rnaseq")

with create_engine(url).begin() as connection:
    connection.execute(text(f'CREATE SCHEMA IF NOT EXISTS "{schema}"'))
    for path in sorted(Path("../seeds").glob("*_raw.csv")):
        table = pd.read_csv(path, encoding="utf-8-sig")
        connection.execute(
            text(f'DROP TABLE IF EXISTS "{schema}"."{path.stem}" CASCADE')
        )
        table.to_sql(path.stem, connection, schema=schema, index=False)
        print(f"Loaded {len(table):,} rows into {schema}.{path.stem}")
