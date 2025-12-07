from extract_load import extract_load_data
from airflow import DAG
from airflow.operators.python import PythonOperator
from datetime import datetime
from airflow import DAG
from airflow.operators.bash import BashOperator
from datetime import datetime

DBT_PROJECT_DIR = "/usr/local/airflow/include/my_project"
DBT_PROFILE_DIR = DBT_PROJECT_DIR



with DAG(
    dag_id="books_dag",
    start_date=datetime(2023, 9, 1),
    schedule="0 12 * * *",
    catchup=False,
) as dag:
    extract_load_task = PythonOperator(
        task_id="extract_load_data",
        python_callable=extract_load_data,
    )


    dbt = BashOperator(
    task_id="dbt_run",
    bash_command=f'cd {DBT_PROJECT_DIR} && dbt run --profiles-dir {DBT_PROFILE_DIR}',
    )

    extract_load_task >> dbt
