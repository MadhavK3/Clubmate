# Clubmate: Event Management Platform

[![Maintenance](https://img.shields.io/badge/Maintained%3F-yes-green.svg)](https://github.com/om29dev/Clubmate/graphs/commit-activity)
[![GitHub license](https://img.shields.io/github/license/om29dev/Clubmate.svg)](https://github.com/om29dev/Clubmate/blob/main/LICENSE)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg?style=flat-square)](http://makeapullrequest.com)
[![GitHub issues](https://img.shields.io/github/issues/om29dev/Clubmate.svg)](https://github.com/om29dev/Clubmate/issues/)
[![GitHub stars](https://img.shields.io/github/stars/om29dev/Clubmate.svg?style=social&label=Star&maxAge=2592000)](https://github.com/om29dev/Clubmate/stargazers/)
[![GitHub forks](https://img.shields.io/github/forks/om29dev/Clubmate.svg?style=social&label=Fork&maxAge=2592000)](https://github.com/om29dev/Clubmate/network/)
[![made-with-python](https://img.shields.io/badge/Made%20with-Python-1f425f.svg)](https://www.python.org/)
[![Open Source Love svg1](https://badges.frapsoft.com/os/v1/open-source.svg?v=103)](https://github.com/om29dev/Clubmate)

## Overview

**Clubmate** is a full-stack, AI-powered event and college club management platform designed to streamline how student organizations coordinate tasks, plan events, manage finances, and connect with alumni mentors.

By combining a **Flutter** cross-platform client with a **FastAPI** backend, **Supabase** (PostgreSQL + Auth), **WebSockets** for real-time club communication, and **Google Gemini** for intelligent recommendations and assistance, Clubmate brings every club workflow into one unified hub.

## Key Features

- **AI-Powered Club Assistant and Insights**
  - **ClubMate Chat**: Conversational AI assistant tailored to each club's context and member skills.
  - **Smart Task Recommendations**: Personalized task suggestions matched to member skills and club goals.
  - **AI Event Planner**: Generates event ideas with category, estimated attendance, difficulty, duration, and required resources.
  - **Growth and Engagement Insights**: Real-time metrics on task completion, member participation, and club activity.
- **Club and Task Management**
  - Create and join clubs with role-based access (`admin`, `lead`, `member`, `treasurer`, `president`, `faculty`, `alumni`).
  - Full task lifecycle management with priorities, due dates, assignees, and club analytics.
- **Event Planning**
  - Create, update, and track club events with dates, locations, categories, and capacity limits.
- **Role-Restricted Finance Tracking**
  - Income and expense tracking restricted to `admin` and `treasurer` roles, with monthly and category breakdowns.
- **Alumni Mentorship Connect**
  - Browse available alumni mentors by skills and request mentorship connections.
- **Real-Time Club Messaging**
  - Club-scoped WebSocket rooms (`/clubs/ws/{club_id}`) with optional JWT authentication.
- **Resume Builder**
  - Generate and download user resumes from profile data.

## Screenshots

| Projects | Events | Members | Finances |
| :---: | :---: | :---: | :---: |
| ![Active Projects](docs/images/projects.webp) | ![Upcoming Events](docs/images/events.webp) | ![Club Members](docs/images/members.webp) | ![Club Finances](docs/images/finances.webp) |

| ClubMate AI | AI Resume Builder | Community Hub | Gamification Hub |
| :---: | :---: | :---: | :---: |
| ![ClubMate AI](docs/images/ai_chat.webp) | ![AI Resume Builder](docs/images/ai_resume.webp) | ![Community Hub](docs/images/community_alumni.webp) | ![Gamification Hub](docs/images/gamification.webp) |

## Tech Stack

| Layer | Technology |
| :--- | :--- |
| **Frontend** | Flutter, Dart, Riverpod, Dio, Flutter ScreenUtil, FL Chart, Syncfusion Charts |
| **Backend** | Python, FastAPI, Uvicorn, Gunicorn, Pydantic v2 |
| **Database and Auth** | Supabase (PostgreSQL + JWT Auth) |
| **AI Engine** | Google Gemini (`google-generativeai`) with automatic model fallback and caching |
| **Real-Time** | FastAPI WebSockets (`ConnectionManager`) |
| **Deployment** | Render (`render.yaml`, `Procfile`) |

## Project Structure

```text
Clubmate/
├── README.md
├── LICENSE
├── CONTRIBUTING.md
├── SECURITY.md
├── backend/                         # FastAPI + Supabase + Gemini AI backend
│   ├── app/
│   │   ├── auth/                    # JWT verification & role-based access control
│   │   ├── database/                # Lazy Supabase client wrapper
│   │   ├── routes/                  # API routers (ai, alumni, auth, clubs, events, finance, resume, tasks, users)
│   │   ├── schemas/                 # Pydantic request/response models
│   │   ├── services/                # Gemini AI, analytics, and WebSocket services
│   │   ├── config.py                # Pydantic Settings
│   │   └── main.py                  # FastAPI app, CORS, middleware, routers
│   ├── DEPLOYMENT.md
│   ├── DEPLOYMENT_CHECKLIST.md
│   ├── env.template
│   ├── Procfile
│   ├── render.yaml
│   ├── requirements.txt
│   └── runtime.txt
└── frontend/                        # Flutter application
    ├── android/                     # Android platform files
    ├── assets/                      # Images, Lottie animations, icons
    ├── lib/
    │   ├── models/                  # Data models & JSON serialization
    │   ├── providers/               # Riverpod state management
    │   ├── screens/                 # App screens
    │   ├── services/                # API service & AI task allocator
    │   ├── theme/                   # Light/dark themes
    │   ├── utils/                   # Constants, helpers, route transitions
    │   ├── widgets/                 # Reusable widgets
    │   └── main.dart                # Application entry point
    ├── analysis_options.yaml
    └── pubspec.yaml
```

## API Overview

Interactive Swagger docs are available at `/docs` and ReDoc at `/redoc` when the backend is running.

| Prefix | Highlights |
| :--- | :--- |
| `/health` | Health check (`GET /`, `GET /health`) |
| `/auth` | `POST /auth/signup`, `POST /auth/login`, `POST /auth/logout` |
| `/users` | `GET /users/profile`, `PATCH /users/skills`, `PATCH /users/social-links`, `GET /users/clubs` |
| `/clubs` | `POST /clubs/`, `GET /clubs/{club_id}/members`, `POST /clubs/{club_id}/join`, `WS /clubs/ws/{club_id}` |
| `/tasks` | `GET /tasks/{club_id}/recommendations`, `POST/GET/PUT /tasks/{club_id}/tasks`, `GET /tasks/{club_id}/analytics` |
| `/events` | `POST/GET/PUT/DELETE /events/{club_id}`, `GET /events/{club_id}/ai-suggestions` |
| `/finance` | `POST/GET/PUT/DELETE /finance/{club_id}`, `GET /finance/{club_id}/analytics` |
| `/alumni` | `GET /alumni/mentors`, `POST /alumni/connect`, `GET/PUT /alumni/connections` |
| `/ai` | `GET /ai/event-suggestions/{club_id}`, `GET /ai/growth-insights/{club_id}`, `POST /ai/chat/{club_id}`, `GET /ai/engagement-insights/{club_id}` |
| `/resume` | `POST /resume/generate`, `GET /resume/download/{file_id}` |

## Getting Started

### Prerequisites

- **Python 3.11+**
- **Flutter SDK** (`>=3.0.0 <4.0.0`)
- A **Supabase** project (URL + anon/service key)
- A **Google Gemini API key**

### 1. Backend Setup

Using the setup script (Windows PowerShell):

```powershell
.\scripts\setup-backend.ps1
```

Or set up manually:

```powershell
cd backend
python -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
Copy-Item env.template .env
```

Edit `backend/.env` with your credentials:

```env
SUPABASE_URL=https://your-project.supabase.co
SUPABASE_KEY=your_supabase_anon_key_here
SUPABASE_JWT_SECRET=your_supabase_jwt_secret_here
GEMINI_API_KEY=your_gemini_api_key_here
DATABASE_URL=your_database_url_here
ALLOWED_ORIGINS=*
```

Run the development server (automatically forwards the port via `adb reverse` if an Android device is connected):

```powershell
.\scripts\start-backend.ps1
```

Or run `uvicorn` directly from `backend/`:

```powershell
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```

### 2. Local Supabase Setup (Optional)

Start local Supabase services and apply migrations:

```powershell
.\scripts\setup-supabase.ps1
```

Pass `-ResetDb` to reset the local database and re-apply all migrations.

### 3. Frontend Setup

```powershell
cd frontend
flutter pub get
flutter run
```

To build a release APK:

```powershell
cd frontend
flutter build apk --release
```

> **Note:** Update `AppConstants.baseUrl` in `frontend/lib/utils/constants.dart` if pointing to a local backend (e.g., `http://10.0.2.2:8000` for Android Emulator or `http://localhost:8000` for web/desktop).

## Supabase Setup

Database migrations are located in `supabase/migrations/`. See [docs/SUPABASE_SETUP.md](docs/SUPABASE_SETUP.md) for instructions on linking your Supabase project and pushing the schema.

## Running Tests

### Backend

```powershell
cd backend
pytest -v
```

### Frontend

```powershell
cd frontend
flutter test
```

## Deployment

The backend is configured for **Render** via [backend/render.yaml](backend/render.yaml) and [backend/Procfile](backend/Procfile). See [backend/DEPLOYMENT.md](backend/DEPLOYMENT.md) and [backend/DEPLOYMENT_CHECKLIST.md](backend/DEPLOYMENT_CHECKLIST.md) for step-by-step instructions.

## Authors

- Madhav Khobare
- Om Bharambe
- Atharva Lokhande
- Sidhant Mattoo
