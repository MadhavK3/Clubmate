"""Basic API, configuration, and schema tests for the Clubmate backend."""

from datetime import datetime, timezone
from fastapi.testclient import TestClient

from app.main import app
from app.config import Settings
from app.schemas.user import UserCreate, UserRole
from app.schemas.club import ClubCreate
from app.schemas.requests import TaskCreate, EventCreate, FinanceRecordCreate


client = TestClient(app)


def test_health_check_root():
    response = client.get("/")
    assert response.status_code == 200
    data = response.json()
    assert data["status"] == "healthy"
    assert "version" in data
    assert "timestamp" in data


def test_health_check_endpoint():
    for path in ("/health", "/health/"):
        response = client.get(path)
        assert response.status_code == 200
        assert response.json()["status"] == "healthy"


def test_cors_origins_parsing():
    wildcard = Settings(allowed_origins="*")
    assert wildcard.cors_origins == ["*"]

    specific = Settings(allowed_origins="http://localhost:3000, https://clubmate.app")
    assert specific.cors_origins == ["http://localhost:3000", "https://clubmate.app"]


def test_schemas_validation():
    user = UserCreate(
        email="student@example.com",
        name="Test Student",
        password="securepassword123",
        role=UserRole.MEMBER,
        skills=["python", "flutter"],
    )
    assert user.email == "student@example.com"
    assert user.role == UserRole.MEMBER

    club = ClubCreate(name="Robotics Club", description="Build robots")
    assert club.name == "Robotics Club"

    task = TaskCreate(title="Order parts", priority="high")
    assert task.priority == "high"

    event = EventCreate(
        title="Hackathon",
        date=datetime.now(timezone.utc),
        time="10:00 AM",
        location="Main Hall",
        category="tech",
        max_attendees=100,
    )
    assert event.max_attendees == 100

    finance = FinanceRecordCreate(
        title="Sponsorship",
        amount=500.0,
        type="income",
        category="sponsorship",
    )
    assert finance.amount == 500.0


def test_protected_routes_require_auth():
    assert client.post("/clubs/", json={"name": "Test"}).status_code in (401, 403)
