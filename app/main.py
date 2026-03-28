from fastapi import FastAPI, Request
from fastapi.middleware.cors import CORSMiddleware
from app.routes import users, clubs, tasks, auth, events, finance, alumni, ai, resume
from app.config import settings
import time
import logging

# Configure logging
logging.basicConfig(level=logging.INFO)
logger = logging.getLogger("hacktopia")

app = FastAPI(
    title="Smart Club Hub API",
    version="1.0.0",
    description="AI-powered college club management backend",
)

# CORS middleware — DO NOT combine allow_origins=["*"] with allow_credentials=True
# Browsers reject that combination. Use specific origins if credentials are needed.
app.add_middleware(
    CORSMiddleware,
    allow_origins=settings.cors_origins,
    allow_credentials=False,  # Safe with "*"; Bearer tokens work via headers
    allow_methods=["*"],
    allow_headers=["*"],
)


# Request logging middleware
@app.middleware("http")
async def log_requests(request: Request, call_next):
    start = time.time()
    response = await call_next(request)
    duration = round((time.time() - start) * 1000, 2)
    logger.info(
        f"{request.method} {request.url.path} → {response.status_code} ({duration}ms)"
    )
    return response


# Include routers
app.include_router(auth.router, prefix="/auth", tags=["Authentication"])
app.include_router(users.router, prefix="/users", tags=["Users"])
app.include_router(clubs.router, prefix="/clubs", tags=["Clubs"])
app.include_router(tasks.router, prefix="/tasks", tags=["Tasks"])
app.include_router(events.router, prefix="/events", tags=["Events"])
app.include_router(finance.router, prefix="/finance", tags=["Finance"])
app.include_router(alumni.router, prefix="/alumni", tags=["Alumni"])
app.include_router(ai.router, prefix="/ai", tags=["AI"])
app.include_router(resume.router, prefix="/resume", tags=["Resume"])


@app.get("/", tags=["Health"])
@app.get("/health", tags=["Health"])
@app.get("/health/", tags=["Health"])
async def health_check():
    logger.info("Health check hit")
    return {
        "status": "healthy",
        "version": settings.version if hasattr(settings, 'version') else "1.0.0",
        "timestamp": time.time()
    }