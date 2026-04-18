# customer-recommendation-api

Legacy-style service with its own local CI definition.

## Local Commands

- Install dependencies: `poetry install`
- Run tests: `PYTHONPATH=src poetry run pytest tests/test_app.py -q`
- Start the API: `PYTHONPATH=src poetry run python -m customer_recommendation_api.main`
- Build the image: `docker build -t customer-recommendation-api:dev .`
- Apply manifests: `kubectl apply -f k8s/`

## Quick Start

Start the service directly:

```bash
poetry install
PYTHONPATH=src poetry run python -m customer_recommendation_api.main
```

In another terminal, verify it is serving traffic:

```bash
curl http://127.0.0.1:8002/
curl http://127.0.0.1:8002/health
```

Build and run the container:

```bash
docker build -t customer-recommendation-api:dev .
docker run --rm -p 8002:8002 customer-recommendation-api:dev
```

Then verify the containerized service:

```bash
curl http://127.0.0.1:8002/
curl http://127.0.0.1:8002/health
```

## Endpoints

- `GET /`
- `GET /health`

## Pipeline

This repo keeps a local CI workflow instead of consuming the shared golden path.
It uses Poetry, pytest, and a repo-local deploy job.
Pushes to `main` build and publish `ghcr.io/primetime-dev/customer-recommendation-api:latest`,
then apply the manifests and force a rollout restart so the Deployment pulls the new mutable tag.
