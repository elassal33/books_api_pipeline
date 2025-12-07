# استخدم صورة Astro Runtime كأساس
FROM astrocrpublic.azurecr.io/runtime:3.0-10


COPY ./dags /opt/airflow/dags


RUN pip install apache-airflow-providers-postgres apache-airflow-providers-http
RUN pip install dbt-snowflake



