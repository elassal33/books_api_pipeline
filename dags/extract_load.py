import requests
import pandas as pd
import snowflake.connector
from airflow import DAG
from datetime import datetime
url="https://openlibrary.org/search.json?q=python"
def extract_load_data():
     response=requests.get(url)
     data = response.json()
     books = pd.json_normalize(data["docs"])
     df = books[[
        "title",
        "author_name",
        "first_publish_year",
        "edition_count",
        "language",
        "ebook_access"
      ]]
     df = df.astype(str)
     conn = snowflake.connector.connect(
        user="dbt",
        password="dbtPassword123",
        account="RYHUYPA-LB72884",
        warehouse="COMPUTE_WH",
        database="BOOK_DB",
        schema="RAW"
    )
     cur = conn.cursor()

     cur.execute("""
    CREATE OR REPLACE TABLE RAW.BOOKS_RAW (
        TITLE STRING,
            AUTHOR_NAME STRING,
            FIRST_PUBLISH_YEAR STRING,
            EDITION_COUNT STRING,
            LANGUAGE STRING,
            EBOOK_ACCESS STRING
    )
    """)

     for _, r in df.iterrows():
        cur.execute("""
            INSERT INTO RAW.BOOKS_RAW (TITLE, AUTHOR_NAME, FIRST_PUBLISH_YEAR, EDITION_COUNT, LANGUAGE, EBOOK_ACCESS)
            VALUES (%s, %s, %s, %s, %s, %s)
        """, (
            r["title"], r["author_name"], r["first_publish_year"], r["edition_count"], r["language"], r["ebook_access"]
        ))

     conn.commit()
     cur.close()
     conn.close()

    