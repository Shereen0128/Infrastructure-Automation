
import pytest
from app.app import app


@pytest.fixture
def client():
    app.config["TESTING"] = True

    with app.test_client() as client:
        yield client


def test_home_page(client):
    response = client.get("/")
    assert response.status_code == 200


def test_health_endpoint(client):
    response = client.get("/health")

    assert response.status_code == 200
    assert response.json["status"] == "healthy"


def test_database_endpoint(client, monkeypatch):
    class DummyConnection:
        def close(self):
            pass

    monkeypatch.setattr(
        "app.app.get_db_connection",
        lambda: DummyConnection()
    )

    response = client.get("/db-check")

    assert response.status_code == 200
    assert response.json["database"] == "connected"
