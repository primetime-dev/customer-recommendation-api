# customer-recommendation-api

Legacy-style service with its own local CI definition.

## Local Commands

- Install dependencies: `poetry install`
- Run tests: `PYTHONPATH=src poetry run pytest tests/test_app.py -q`
- Start the API: `PYTHONPATH=src poetry run python -m customer_recommendation_api.main`
- Build the image: `docker build -t customer-recommendation-api:dev .`
- Apply manifests: `kubectl apply -f k8s/`

## Endpoints

- `GET /`
- `GET /health`

## Pipeline

This repo keeps a local CI workflow instead of consuming the shared golden path.
It uses Poetry, pytest, and a repo-local deploy job.
Pushes to `main` build and publish `ghcr.io/primetime-dev/customer-recommendation-api:latest`,
then apply the manifests and force a rollout restart so the Deployment pulls the new mutable tag.
