# Clubmate — Smart Club Hub 🎓✨

![Version](https://img.shields.io/badge/version-1.0.0-blue.svg)
![Backend](https://img.shields.io/badge/Backend-FastAPI-009688.svg?logo=fastapi&logoColor=white)
![Frontend](https://img.shields.io/badge/Frontend-Flutter-02569B.svg?logo=flutter&logoColor=white)
![Database](https://img.shields.io/badge/Database-Supabase-3ECF8E.svg?logo=supabase&logoColor=white)
![AI](https://img.shields.io/badge/AI-Google%20Gemini-4285F4.svg?logo=google&logoColor=white)
![Python](https://img.shields.io/badge/Python-3.11+-3776AB.svg?logo=python&logoColor=white)

## Overview 🔭

**Clubmate (Smart Club Hub)** is a full-stack, AI-powered college club management platform designed to streamline how student organizations coordinate tasks, plan events, manage finances, and connect with alumni mentors.

By combining a **Flutter** cross-platform client with a **FastAPI** backend, **Supabase** (PostgreSQL + Auth), **WebSockets** for real-time club communication, and **Google Gemini** for intelligent recommendations and assistance, Clubmate brings every club workflow into one unified hub.

> "Manage clubs smarter—from AI task recommendations and event planning to real-time collaboration and alumni mentorship."

---

## ✨ Key Features

- **🤖 AI-Powered Club Assistant & Insights**
  - **ClubMate Chat**: Conversational AI assistant tailored to each club's context and member skills.
  - **Smart Task Recommendations**: Personalized task suggestions matched to member skills and club goals.
  - **AI Event Planner**: Generates unique event ideas with category, estimated attendance, difficulty, duration, and required resources.
  - **Growth & Engagement Insights**: Real-time metrics on task completion, member participation, and club activity.
- **📋 Club & Task Management**
  - Create and join clubs with role-based access (`admin`, `lead`, `member`, `treasurer`, `president`, `faculty`, `alumni`).
  - Full task lifecycle management with priorities, due dates, assignees, and club analytics.
- **📅 Event Planning**
  - Create, update, and track club events with dates, locations, categories, and capacity limits.
- **💰 Role-Restricted Finance Tracking**
  - Income and expense tracking restricted to `admin` and `treasurer` roles, with monthly and category breakdowns.
- **🎓 Alumni Mentorship Connect**
  - Browse available alumni mentors by skills and request mentorship connections.
- **⚡ Real-Time Club Messaging**
  - Club-scoped WebSocket rooms (`/clubs/ws/{club_id}`) with optional JWT authentication.
- **📄 Resume Builder**
  - Generate and download user resumes from profile data.

---

## 🏗️ Tech Stack

| Layer | Technology |
| :--- | :--- |
| **Frontend** | Flutter, Dart, Riverpod, Dio, Flutter ScreenUtil, FL Chart, Syncfusion Charts |
| **Backend** | Python, FastAPI, Uvicorn, Gunicorn, Pydantic v2 |
| **Database & Auth** | Supabase (PostgreSQL + JWT Auth) |
| **AI Engine** | Google Gemini (`google-generativeai`) with automatic model fallback & caching |
| **Real-Time** | FastAPI WebSockets (`ConnectionManager`) |
| **Deployment** | Render (`render.yaml`, `Procfile`) |

---

## 📁 Project Structure

```text
Clubmate-Hacktopia-backend/
├── README.md                        # Project documentation
├── backend/                         # FastAPI + Supabase + Gemini AI backend
│   ├── app/
│   │   ├── auth/
│   │   │   ├── __init__.py
│   │   │   └── dependencies.py      # JWT verification & role-based access control
│   │   ├── database/
│   │   │   ├── __init__.py
│   │   │   └── supabase_client.py   # Lazy Supabase client wrapper
│   │   ├── routes/
│   │   │   ├── ai.py                # AI event suggestions, growth insights, chat, engagement
│   │   │   ├── alumni.py            # Alumni mentors & connection requests
│   │   │   ├── auth.py              # Signup, login, logout
│   │   │   ├── clubs.py             # Club CRUD, membership, WebSocket chat
│   │   │   ├── events.py            # Event CRUD & AI suggestions
│   │   │   ├── finance.py           # Finance records & analytics (admin/treasurer)
│   │   │   ├── resume.py            # Resume generation & download
│   │   │   ├── tasks.py             # Tasks, analytics, AI recommendations
│   │   │   └── users.py             # User profile, skills, social links, clubs
│   │   ├── schemas/
│   │   │   ├── __init__.py
│   │   │   ├── club.py
│   │   │   ├── extended.py
│   │   │   ├── requests.py
│   │   │   └── user.py
│   │   ├── services/
│   │   │   ├── __init__.py
│   │   │   ├── ai_service.py        # Gemini integration, caching, fallback
│   │   │   ├── analytics_service.py # Club task & skill analytics
│   │   │   └── realtime_service.py  # WebSocket connection manager
│   │   ├── __init__.py
│   │   ├── config.py                # Pydantic Settings
│   │   └── main.py                  # FastAPI app, CORS, middleware, routers
│   ├── DEPLOYMENT.md                # Deployment guide
│   ├── DEPLOYMENT_CHECKLIST.md      # Pre-deployment checklist
│   ├── env.template                 # Environment variable template
│   ├── Procfile                     # Gunicorn/Uvicorn start command
│   ├── render.yaml                  # Render blueprint
│   ├── requirements.txt             # Python dependencies
│   └── runtime.txt                  # Python runtime version
└── frontend/                        # Flutter application
    ├── android/                     # Android platform files
    ├── assets/                      # Images, Lottie animations, icons
    ├── lib/
    │   ├── models/                  # Data models & JSON serialization
    │   ├── providers/               # Riverpod state management
    │   ├── screens/                 # App screens (dashboard, AI, events, finance, etc.)
    │   ├── services/                # API service & AI task allocator
    │   ├── theme/                   # Light/dark themes
    │   ├── utils/                   # Constants, helpers, route transitions
    │   ├── widgets/                 # Reusable animated & glassmorphic widgets
    │   └── main.dart                # Application entry point
    ├── analysis_options.yaml
    ├── pubspec.yaml
    └── README.md
```

---

## 🔌 API Overview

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

---

## 🚀 Getting Started

### Prerequisites
- **Python 3.11+**
- **Flutter SDK** (`>=3.0.0 <4.0.0`)
- A **Supabase** project (URL + anon/service key)
- A **Google Gemini API key**

### 1. Backend Setup

```bash
cd backend
python -m venv .venv
# Windows: .venv\Scripts\activate
# macOS/Linux: source .venv/bin/activate

pip install -r requirements.txt
cp env.template .env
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

Run the development server:

```bash
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```

### 2. Frontend Setup

```bash
cd frontend
flutter pub get
flutter run
```

> **Note:** Update `AppConstants.baseUrl` in `frontend/lib/utils/constants.dart` if pointing to a local backend (e.g., `http://10.0.2.2:8000` for Android Emulator or `http://localhost:8000` for web/desktop).

---

## ☁️ Deployment

The backend is configured for **Render** via [backend/render.yaml](file:///c:/Users/MADHAV/Downloads/master/Clubmate-Hacktopia-backend/backend/render.yaml) and [backend/Procfile](file:///c:/Users/MADHAV/Downloads/master/Clubmate-Hacktopia-backend/backend/Procfile). See [backend/DEPLOYMENT.md](file:///c:/Users/MADHAV/Downloads/master/Clubmate-Hacktopia-backend/backend/DEPLOYMENT.md) and [backend/DEPLOYMENT_CHECKLIST.md](file:///c:/Users/MADHAV/Downloads/master/Clubmate-Hacktopia-backend/backend/DEPLOYMENT_CHECKLIST.md) for step-by-step instructions.
