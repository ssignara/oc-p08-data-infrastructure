FROM python:3.11-slim

WORKDIR /app

RUN pip install --no-cache-dir dbt-core dbt-postgres

# Projet dbt
COPY dbt/forecast2_dbt /app

# Profil dbt
RUN mkdir -p /root/.dbt
COPY dbt/profiles.yml /root/.dbt/profiles.yml

CMD ["sh", "-c", "dbt deps && dbt run && dbt test"]