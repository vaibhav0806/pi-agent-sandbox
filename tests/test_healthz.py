"""Tests for the health check endpoint."""

from fastapi.testclient import TestClient

from app.main import app

client = TestClient(app)


def test_healthz_returns_200_ok() -> None:
    """Verify /healthz returns 200 OK with body 'ok'."""
    response = client.get("/healthz")
    assert response.status_code == 200
    assert response.text == "ok"
