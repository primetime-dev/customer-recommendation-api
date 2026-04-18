FROM python:3.13-slim

WORKDIR /app

COPY pyproject.toml poetry.lock ./
RUN pip install --no-cache-dir poetry==1.8.5 \
    && poetry config virtualenvs.create false  \
    && poetry install --only main --no-interaction --no-root

COPY src ./src
ENV PYTHONPATH=/app/src

EXPOSE 8002

CMD ["python", "-m", "customer_recommendation_api.main"]
