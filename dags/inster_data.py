import psycopg2
from airflow.providers.postgres.hooks.postgres import PostgresHook
def insert_data():
    hook = PostgresHook(postgres_conn_id='my_postgres') 
    conn=   hook.get_conn()
    cursor = conn.cursor()