FROM python:3.13-slim

WORKDIR /app

COPY pyproject.toml poetry.lock ./
RUN pip install --no-cache-dir poetry \
    && poetry config virtualenvs.create false \
    && poetry install --only main --no-interaction --no-root

COPY src ./src
ENV PYTHONPATH=/app/src

EXPOSE 8002

CMD ["flask", "--app", "customer_recommendation_api.main:app", "run", "--host=0.0.0.0", "--port=8002"]
