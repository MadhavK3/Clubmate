# Collabverse Backend

A collaborative workspace platform with AI-powered task recommendations and real-time collaboration.

## Tech Stack
- Python + FastAPI
- Google Gemini API
- Supabase (PostgreSQL + Auth)
- Real-time with WebSockets

## Local Development

1. Install dependencies:
```bash
pip install -r requirements.txt
```

2. Set up environment variables in `.env`:
```
SUPABASE_URL=your_supabase_url
SUPABASE_KEY=your_supabase_key
GEMINI_API_KEY=your_gemini_key
```

3. Run the server:
```bash
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```

## Deployment on Render

1. Fork this repository
2. Connect your GitHub account to Render
3. Create a new Web Service
4. Point to this repository
5. Set the following environment variables in Render:
   - `SUPABASE_URL`
   - `SUPABASE_KEY` 
   - `GEMINI_API_KEY`

The service will automatically deploy with the configuration in `render.yaml`.

## API Documentation

Visit `/docs` for interactive API documentation.

Health check endpoint: `/health`